import 'dart:convert';
import 'dart:math';

import 'package:invoiso/common/setting_key.dart';
import 'package:invoiso/database/database_helper.dart' show seedCompanyEmail, seedCompanyPhone;
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/repositories/settings_repository.dart';
import 'package:invoiso/utils/password_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What the user proves they know on Forgot username (PasswordRecoveryPlan.md).
/// [supportCode] = the developer-signed Installation ID response code (checked
/// by the screen with ResetCodeVerifier; [findUsernames] doesn't handle it).
enum UsernameProof { email, phone, password, supportCode }

/// Admin usernames — what email / phone / support-code proof reveals (D2).
List<String> adminUsernames(List<User> users) =>
    [for (final u in users) if (u.isAdmin()) u.username];

/// Usernames revealed for [input] (PasswordRecoveryPlan.md Part 1, D2):
/// company email / phone (only real values, never the seed placeholders) →
/// the admin usernames; a password → the user(s) it belongs to.
List<String> findUsernames(UsernameProof proof, String input,
    {required CompanyInfo? company, required List<User> users}) {
  final value = input.trim();
  if (value.isEmpty) return const [];
  List<String> admins() => adminUsernames(users);
  switch (proof) {
    case UsernameProof.email:
      final email = (company?.email ?? '').trim().toLowerCase();
      if (email.isEmpty || email == seedCompanyEmail) return const [];
      return value.toLowerCase() == email ? admins() : const [];
    case UsernameProof.phone:
      String digits(String s) => s.replaceAll(RegExp(r'\D'), '');
      final phone = digits(company?.phone ?? '');
      final typed = digits(value);
      if (phone.isEmpty || phone.endsWith(seedCompanyPhone) || typed.isEmpty) return const [];
      // Same number with or without a country code (+91 98765 43210 = 9876543210).
      final (long, short) = phone.length >= typed.length ? (phone, typed) : (typed, phone);
      final match = long == short || (short.length >= 10 && long.endsWith(short));
      return match ? admins() : const [];
    case UsernameProof.password:
      return [
        for (final u in users)
          if (PasswordUtils.verify(input, u.password, u.salt)) u.username
      ];
    case UsernameProof.supportCode:
      return const [];
  }
}

/// Wrong-try waits for Forgot username and the recovery code (D6): every 5
/// wrong tries → 1 min, then 2 min, then 30 min (and 30 min from then on).
/// Per company, in shared_prefs so closing the app doesn't skip a wait; a
/// success resets it.
class RecoveryLockout {
  RecoveryLockout(this.companyId);

  final String companyId;
  static const triesPerWait = 5;
  static const waits = [Duration(minutes: 1), Duration(minutes: 2), Duration(minutes: 30)];

  String get _failsKey => 'recovery_fails_$companyId';
  String get _untilKey => 'recovery_locked_until_$companyId';

  /// Time left before another try is allowed; null = not locked.
  Future<Duration?> remaining({DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final until = prefs.getInt(_untilKey);
    if (until == null) return null;
    final left = DateTime.fromMillisecondsSinceEpoch(until)
        .difference(now ?? DateTime.now());
    return left > Duration.zero ? left : null;
  }

  /// Counts a wrong try; returns the wait it starts, if any.
  Future<Duration?> recordFailure({DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final fails = (prefs.getInt(_failsKey) ?? 0) + 1;
    await prefs.setInt(_failsKey, fails);
    if (fails % triesPerWait != 0) return null;
    final step = fails ~/ triesPerWait - 1;
    final wait = waits[step < waits.length ? step : waits.length - 1];
    await prefs.setInt(
        _untilKey, (now ?? DateTime.now()).add(wait).millisecondsSinceEpoch);
    return wait;
  }

  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_failsKey);
    await prefs.remove(_untilKey);
  }
}

/// Admin recovery codes (PasswordRecoveryPlan.md Part 2): 16 characters from
/// an alphabet without look-alikes (no 0/O, 1/I/L, U), shown as
/// `K7QM-2XRP-9WDT-HF4C`. Only a salted hash is kept, in one settings entry
/// (SettingKey.recoveryCodes: userId → {hash, salt, createdAt}), so backup /
/// restore carries it with no schema change. A new code replaces the old one.
class RecoveryCodes {
  RecoveryCodes(this._settings);

  final SettingsRepository _settings;
  static const alphabet = '23456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const length = 16;

  /// A new random code, formatted in groups of 4.
  static String generate([Random? random]) {
    final r = random ?? Random.secure();
    return format(String.fromCharCodes(
        List.generate(length, (_) => alphabet.codeUnitAt(r.nextInt(alphabet.length)))));
  }

  /// Typed code → bare upper-case characters (spaces, dashes, case ignored).
  static String normalize(String input) =>
      input.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  static String format(String code) {
    final c = normalize(code);
    return [for (var i = 0; i < c.length; i += 4) c.substring(i, min(i + 4, c.length))].join('-');
  }

  Future<Map<String, dynamic>> _read() async {
    final raw = await _settings.getSetting(SettingKey.recoveryCodes);
    if (raw == null || raw.trim().isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : {};
    } catch (_) {
      return {};
    }
  }

  /// Makes and stores a new code for [userId] (the old one stops working);
  /// returns it formatted — the only time it is ever shown.
  ///
  /// M2: creating a code replaces the admin's credential, so the service
  /// itself checks the acting user — an admin creating their own code —
  /// instead of trusting every screen to gate it.
  Future<String> create(String userId,
      {required User actingUser, Random? random, DateTime? now}) async {
    if (!actingUser.isAdmin() || actingUser.id != userId) {
      throw StateError(
          'Only an admin can create their own recovery code.');
    }
    final code = generate(random);
    final salt = PasswordUtils.generateSalt();
    final all = await _read();
    all[userId] = {
      'hash': PasswordUtils.hashWithSalt(normalize(code), salt),
      'salt': salt,
      'createdAt': (now ?? DateTime.now()).toIso8601String(),
    };
    await _settings.setSetting(SettingKey.recoveryCodes, jsonEncode(all));
    return code;
  }

  Future<bool> hasCode(String userId) async => (await _read())[userId] is Map;

  Future<bool> verify(String userId, String input) async {
    final entry = (await _read())[userId];
    final code = normalize(input);
    if (entry is! Map || code.length != length) return false;
    final hash = entry['hash'], salt = entry['salt'];
    if (hash is! String || salt is! String) return false;
    return PasswordUtils.hashWithSalt(code, salt) == hash;
  }
}

/// Existing installs (D4): after an admin logs in with no recovery code, offer
/// one; "Later" asks again in 7 days. Per company + user, in shared_prefs.
class RecoveryCodePrompt {
  static const snooze = Duration(days: 7);

  static String _laterKey(String companyId, String userId) =>
      'recovery_code_later_${companyId}_$userId';

  static Future<bool> shouldOffer(User user, RecoveryCodes codes, String companyId,
      {DateTime? now}) async {
    if (!user.isAdmin() || await codes.hasCode(user.id)) return false;
    final prefs = await SharedPreferences.getInstance();
    final later = prefs.getInt(_laterKey(companyId, user.id));
    if (later == null) return true;
    return !(now ?? DateTime.now())
        .isBefore(DateTime.fromMillisecondsSinceEpoch(later).add(snooze));
  }

  static Future<void> later(String companyId, String userId, {DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
        _laterKey(companyId, userId), (now ?? DateTime.now()).millisecondsSinceEpoch);
  }
}
