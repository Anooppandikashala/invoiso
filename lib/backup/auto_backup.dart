import 'dart:convert';

import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/company_registry_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:path/path.dart';

enum AutoBackupEvery { off, hourly, daily, weekly, monthly }

/// When this company is backed up automatically (Settings → Backup), stored as
/// JSON in SettingKey.autoBackupSchedule. Never set = daily at 18:00.
class AutoBackupSchedule {
  const AutoBackupSchedule({
    this.every = AutoBackupEvery.daily,
    this.hour = 18,
    this.minute = 0,
    this.weekday = DateTime.monday,
    this.monthDay = 1,
  });

  final AutoBackupEvery every;
  final int hour;
  final int minute;
  final int weekday; // DateTime.monday … DateTime.sunday
  final int monthDay; // 1–31; a shorter month uses its last day

  factory AutoBackupSchedule.parse(String? raw) {
    const d = AutoBackupSchedule();
    try {
      final m = jsonDecode(raw!) as Map<String, dynamic>;
      int read(String key, int min, int max, int fallback) {
        final v = m[key];
        return v is int && v >= min && v <= max ? v : fallback;
      }

      return AutoBackupSchedule(
        every: AutoBackupEvery.values.asNameMap()[m['every']] ?? d.every,
        hour: read('hour', 0, 23, d.hour),
        minute: read('minute', 0, 59, d.minute),
        weekday: read('weekday', 1, 7, d.weekday),
        monthDay: read('monthDay', 1, 31, d.monthDay),
      );
    } catch (_) {
      return d;
    }
  }

  String encode() => jsonEncode({
        'every': every.name,
        'hour': hour,
        'minute': minute,
        'weekday': weekday,
        'monthDay': monthDay,
      });

  AutoBackupSchedule copyWith(
          {AutoBackupEvery? every, int? hour, int? minute, int? weekday, int? monthDay}) =>
      AutoBackupSchedule(
        every: every ?? this.every,
        hour: hour ?? this.hour,
        minute: minute ?? this.minute,
        weekday: weekday ?? this.weekday,
        monthDay: monthDay ?? this.monthDay,
      );

  /// The latest planned time that has passed at [now]; null when off.
  DateTime? _lastPlanned(DateTime now) {
    DateTime at(int year, int month, int day) =>
        DateTime(year, month, day, hour, minute);
    DateTime inMonth(int month) {
      final lastDay = DateTime(now.year, month + 1, 0).day;
      return at(now.year, month, monthDay > lastDay ? lastDay : monthDay);
    }

    switch (every) {
      case AutoBackupEvery.off:
        return null;
      case AutoBackupEvery.hourly:
        return now.subtract(const Duration(hours: 1));
      case AutoBackupEvery.daily:
        final today = at(now.year, now.month, now.day);
        return today.isAfter(now) ? at(now.year, now.month, now.day - 1) : today;
      case AutoBackupEvery.weekly:
        final day = now.day - (now.weekday - weekday) % 7;
        final slot = at(now.year, now.month, day);
        return slot.isAfter(now) ? at(now.year, now.month, day - 7) : slot;
      case AutoBackupEvery.monthly:
        final slot = inMonth(now.month);
        return slot.isAfter(now) ? inMonth(now.month - 1) : slot;
    }
  }

  bool isDue(DateTime? lastBackup, DateTime now) {
    final planned = _lastPlanned(now);
    return planned != null && (lastBackup == null || lastBackup.isBefore(planned));
  }

  /// The planned time that passed before the company was opened at [openedAt],
  /// so no backup was made; null if none. Hourly is never missed: with the app
  /// closed overnight that would be every morning.
  DateTime? missed(DateTime? lastBackup, DateTime openedAt, DateTime now) {
    if (every == AutoBackupEvery.hourly || lastBackup == null) return null;
    final planned = _lastPlanned(now);
    return planned != null && planned.isBefore(openedAt) && lastBackup.isBefore(planned)
        ? planned
        : null;
  }
}

/// Backs up the open company when its schedule says so. Checked once a minute
/// while the app is open (main.dart). A time missed before the company was
/// opened is not made silently: the next login asks (backup_missed_dialog).
class AutoBackup {
  static bool _running = false;
  static DateTime? _retryAfter;
  static String? _openPath;
  static DateTime _openedAt = DateTime(0);

  /// Why the last automatic backup failed; null after a good one.
  static String? lastError;

  static Future<AutoBackupSchedule> schedule() async => AutoBackupSchedule.parse(
      await BackendServices.settings.getSetting(SettingKey.autoBackupSchedule));

  static Future<void> saveSchedule(AutoBackupSchedule schedule) async {
    _retryAfter = null;
    _openedAt = DateTime(0); // a time already past in the new schedule isn't "missed"
    await BackendServices.settings
        .setSetting(SettingKey.autoBackupSchedule, schedule.encode());
  }

  /// Call before any check: a newly opened company starts fresh.
  static void _noteOpen(String path, DateTime now) {
    if (path == _openPath) return;
    _openPath = path;
    _openedAt = now;
    _retryAfter = null;
    lastError = null;
  }

  /// Returns the error of a backup that failed for the first time in a row,
  /// so the user is told once and not on every retry (hourly).
  static Future<String?> runIfDue({DateTime? at}) async {
    final now = at ?? DateTime.now();
    final path = DatabaseHelper.path;
    if (_running || BackupManager.isRestoring || path == null) return null;
    _noteOpen(path, now);
    if (_retryAfter?.isAfter(now) ?? false) return null;
    final alreadyTold = lastError != null;
    final error = await _run(path, now, (last) async {
      final s = await schedule();
      return s.isDue(last, now) && s.missed(last, _openedAt, now) == null;
    });
    return alreadyTold ? null : error;
  }

  /// Makes the automatic backup now; returns the error, or null when done.
  static Future<String?> backUpNow() async {
    while (_running) {
      await Future.delayed(const Duration(milliseconds: 200));
    }
    return _run(DatabaseHelper.path!, DateTime.now(), (_) async => true);
  }

  /// What to tell the user at login: the last automatic backup failed
  /// ([error]) or was missed ([planned]); null when all is well.
  static Future<({DateTime planned, String? error})?> problemAtLogin(
      {DateTime? at}) async {
    final now = at ?? DateTime.now();
    final path = DatabaseHelper.path;
    if (path == null) return null;
    _noteOpen(path, now);
    try {
      final s = await schedule();
      if (s.every == AutoBackupEvery.off) return null;
      if (lastError != null) return (planned: now, error: lastError);
      final id = await CompanyRegistryService.getActiveCompanyId() ?? defaultCompanyId;
      final manager = BackupManager();
      final last = manager.lastAutoBackup(await manager.getBackupList(id), now: now);
      final planned = s.missed(last, _openedAt, now);
      return planned == null ? null : (planned: planned, error: null);
    } catch (_) {
      return null; // never keeps the user from logging in
    }
  }

  static Future<String?> _run(String path, DateTime now,
      Future<bool> Function(DateTime? last) isDue) async {
    _running = true;
    try {
      final id = await CompanyRegistryService.getActiveCompanyId() ?? defaultCompanyId;
      // Another company is being opened right now: next minute.
      if (basename(path) != await CompanyRegistryService.getActiveCompanyDbFileName()) {
        return null;
      }
      final result = await BackupManager().performAutoBackup(
        companyId: id,
        companyName: await CompanyRegistryService.getActiveCompanyName(),
        dbPath: path,
        isDue: isDue,
        now: now,
      );
      if (result == null) return null;
      if (result.success) {
        lastError = null;
        return null;
      }
      _retryAfter = now.add(const Duration(hours: 1));
      return lastError = result.message;
    } catch (_) {
      return null; // database not readable: the app reports that itself
    } finally {
      _running = false;
    }
  }
}
