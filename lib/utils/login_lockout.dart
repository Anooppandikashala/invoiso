import 'package:shared_preferences/shared_preferences.dart';
import 'package:invoiso/utils/app_logger.dart';

const _tag = 'LoginLockout';

/// Persisted per-username login rate limiting (M1).
///
/// State lives in SharedPreferences (keys `login_failures_<username>`,
/// `login_locked_until_<username>`, `login_lockouts_<username>`) so a lockout
/// survives an app restart. Time-based expiry means no account — including
/// the seeded `admin` — can ever be locked forever.
///
/// Lockout schedule: after [maxAttempts] consecutive failed attempts the
/// account locks for [firstLockout]; each further lockout without an
/// intervening successful login locks for [repeatLockout]:
///   lockout #1 → 15 minutes, lockout #2 and later → 1 hour.
/// A successful login clears the failure count and the lockout count, so the
/// escalation restarts from 15 minutes after the next run of failures.
///
/// Scope, stated honestly: this defends the unattended-machine / kiosk case
/// only. With the database unencrypted (H2, plaintext SQLite), anyone with
/// read access to the app's files bypasses login entirely — no lockout can
/// stop that.
class LoginLockout {
  static const int maxAttempts = 5;
  static const Duration firstLockout = Duration(minutes: 15);
  static const Duration repeatLockout = Duration(hours: 1);

  final DateTime Function() _now;

  LoginLockout({DateTime Function()? now}) : _now = now ?? DateTime.now;

  static String _failuresKey(String username) => 'login_failures_$username';
  static String _lockedUntilKey(String username) =>
      'login_locked_until_$username';
  static String _lockoutsKey(String username) => 'login_lockouts_$username';

  /// The lockout expiry for [username], or null when not currently locked.
  /// An expired lockout reads as not locked (the stored keys are left in
  /// place; [recordFailure] / [recordSuccess] clean them up).
  Future<DateTime?> lockedUntil(
      SharedPreferences prefs, String username) async {
    final millis = prefs.getInt(_lockedUntilKey(username));
    if (millis == null) return null;
    final until = DateTime.fromMillisecondsSinceEpoch(millis);
    if (!_now().isBefore(until)) return null;
    return until;
  }

  /// Human-readable remaining lockout, e.g. "14 minutes" or "1 hour 5 minutes".
  /// Rounds up to the next whole minute: a lockout that started a second ago
  /// still reads as the full "15 minutes", not "14 minutes".
  static String formatRemaining(Duration remaining) {
    if (remaining < const Duration(minutes: 1)) return 'less than a minute';
    final totalMinutes = (remaining.inSeconds + 59) ~/ 60;
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours >= 1) {
      final hourPart =
          '$hours hour${hours == 1 ? '' : 's'}';
      return minutes == 0
          ? hourPart
          : '$hourPart $minutes minute${minutes == 1 ? '' : 's'}';
    }
    return '$totalMinutes minute${totalMinutes == 1 ? '' : 's'}';
  }

  /// Records a failed login. Returns the lockout expiry when this failure
  /// trips the lockout, or null when the account is not (yet) locked.
  Future<DateTime?> recordFailure(
      SharedPreferences prefs, String username) async {
    final now = _now();
    final failures = (prefs.getInt(_failuresKey(username)) ?? 0) + 1;
    if (failures < maxAttempts) {
      await prefs.setInt(_failuresKey(username), failures);
      AppLogger.w(_tag, 'Failed login $failures/$maxAttempts for $username');
      return null;
    }
    final lockouts = (prefs.getInt(_lockoutsKey(username)) ?? 0) + 1;
    final duration = lockouts <= 1 ? firstLockout : repeatLockout;
    final until = now.add(duration);
    await prefs.setInt(_failuresKey(username), 0);
    await prefs.setInt(_lockoutsKey(username), lockouts);
    await prefs.setInt(
        _lockedUntilKey(username), until.millisecondsSinceEpoch);
    AppLogger.w(
        _tag, 'Account $username locked until $until (lockout #$lockouts)');
    return until;
  }

  /// Records a successful login: clears the failure count, any lockout, and
  /// the lockout escalation count.
  Future<void> recordSuccess(SharedPreferences prefs, String username) async {
    await prefs.remove(_failuresKey(username));
    await prefs.remove(_lockedUntilKey(username));
    await prefs.remove(_lockoutsKey(username));
  }
}
