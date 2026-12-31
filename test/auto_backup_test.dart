// Automatic backups (Issues.md #33): the schedule, what is kept, and the card
// on Settings → Backup.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/backup/auto_backup.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/database/company_registry_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/invoice_attachment_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/settings/backup_management_screen.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/widgets/backup_missed_dialog.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('schedule', () {
    const e = AutoBackupEvery.values;
    // 2026-12-27 is a Sunday.
    final now = DateTime(2026, 12, 27, 19);
    void check(AutoBackupSchedule s, DateTime planned, {DateTime? at}) {
      final t = at ?? now;
      expect(s.isDue(null, t), isTrue);
      expect(s.isDue(planned.subtract(const Duration(minutes: 1)), t), isTrue,
          reason: '$planned was missed');
      expect(s.isDue(planned, t), isFalse, reason: '$planned was done');
    }

    test('hourly, daily, weekly, monthly, off', () {
      check(AutoBackupSchedule(every: e.byName('hourly')), DateTime(2026, 12, 27, 18));
      check(const AutoBackupSchedule(), DateTime(2026, 12, 27, 18));
      check(const AutoBackupSchedule(hour: 20), DateTime(2026, 12, 26, 20));
      const weekly = AutoBackupSchedule(every: AutoBackupEvery.weekly);
      check(weekly, DateTime(2026, 12, 21, 18));
      check(weekly.copyWith(weekday: DateTime.sunday), DateTime(2026, 12, 27, 18));
      check(weekly.copyWith(weekday: DateTime.sunday, hour: 20), DateTime(2026, 12, 20, 20));
      const monthly = AutoBackupSchedule(every: AutoBackupEvery.monthly, monthDay: 31);
      check(monthly, DateTime(2026, 11, 30, 18)); // November has 30 days
      check(monthly, DateTime(2026, 2, 28, 18), at: DateTime(2026, 3, 5));
      check(monthly, DateTime(2025, 12, 31, 18), at: DateTime(2026, 1, 5));
      expect(const AutoBackupSchedule(every: AutoBackupEvery.off).isDue(null, now), isFalse);
    });

    test('saved form; missing or broken = every day at 18:00', () {
      const s = AutoBackupSchedule(every: AutoBackupEvery.weekly, hour: 9,
          minute: 30, weekday: 5, monthDay: 31);
      expect(AutoBackupSchedule.parse(s.encode()).encode(), s.encode());
      for (final raw in [null, '', 'x', '[]', '{"every":"x","hour":99,"minute":"1"}']) {
        expect(AutoBackupSchedule.parse(raw).encode(), const AutoBackupSchedule().encode());
      }
    });
  });

  test('missed: only a planned time before the company was opened', () {
    final now = DateTime(2026, 12, 27, 9);
    final opened = DateTime(2026, 12, 27, 8, 55);
    final slot = DateTime(2026, 12, 26, 18);
    final last = DateTime(2026, 12, 25, 18);
    const daily = AutoBackupSchedule();
    expect(daily.missed(last, opened, now), slot);
    expect(daily.missed(slot, opened, now), isNull, reason: 'was made');
    expect(daily.missed(null, opened, now), isNull, reason: 'first one ever');
    expect(daily.missed(last, DateTime(2026, 12, 26, 17), now), isNull,
        reason: 'app was open: made without asking');
    expect(daily.copyWith(every: AutoBackupEvery.hourly).missed(last, opened, now), isNull);
    expect(daily.copyWith(every: AutoBackupEvery.off).missed(last, opened, now), isNull);
  });

  group('with a database', () {
    late Directory tmp;

    setUpAll(() {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
      BackendServices.configure(
        settings: SqliteSettingsRepository(),
        companyInfo: SqliteCompanyInfoRepository(),
        invoices: SqliteInvoiceRepository(),
        payments: SqlitePaymentRepository(),
        installation: SqliteInstallationRepository(),
        attachments: SqliteInvoiceAttachmentRepository(),
        returns: SqliteReturnRepository(),
        companyRegistry: SqliteCompanyRegistryRepository(),
      );
    });

    Future<void> start() async {
      tmp = Directory.systemTemp.createTempSync('invoiso_auto_backup_test');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
              const MethodChannel('plugins.flutter.io/path_provider'),
              (call) async => tmp.path);
      SharedPreferences.setMockInitialValues({});
      await CompanyRegistryService.ensureDefaultCompanyRegistered();
      await DatabaseHelper()
          .switchToFile(await CompanyRegistryService.getActiveCompanyDbFileName());
    }

    Future<void> stop() async {
      await DatabaseHelper().close();
      tmp.deleteSync(recursive: true);
    }

    // Real file reads need real time, one pass each.
    Future<void> wait(WidgetTester tester) async {
      for (var i = 0; i < 40; i++) {
        await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Directory folder() => Directory(join(tmp.path, 'backups', defaultCompanyId));
    List<String> names() => folder().existsSync()
        ? (folder().listSync().map((f) => basename(f.path)).toList()..sort())
        : [];
    void put(String prefix, DateTime t) => File(join(folder().path,
            '${prefix}Co_${t.toIso8601String().replaceAll(':', '-')}.invoicedb'))
        .writeAsStringSync('x');

    test('runs once per planned time; off never runs; own backups do not count', () async {
      await start();
      addTearDown(stop);
      final own = await BackupManager()
          .createBackup(companyId: defaultCompanyId, companyName: 'Co');
      expect(basename(own.filePath!), startsWith('invoice_backup_'));

      await AutoBackup.saveSchedule(const AutoBackupSchedule(every: AutoBackupEvery.off));
      expect(await AutoBackup.runIfDue(), isNull);
      expect(names(), hasLength(1));

      await AutoBackup.saveSchedule(const AutoBackupSchedule(every: AutoBackupEvery.hourly));
      await AutoBackup.runIfDue();
      await AutoBackup.runIfDue();
      expect(names().where((f) => f.startsWith('auto_backup_')), hasLength(1));
      await AutoBackup.runIfDue(at: DateTime.now().add(const Duration(minutes: 61)));
      expect(names().where((f) => f.startsWith('auto_backup_')), hasLength(2));
      expect(names(), hasLength(3));
    });

    test('cleanup: newest 5 + one per day for 7 days; own and old backups stay', () async {
      await start();
      addTearDown(stop);
      folder().createSync(recursive: true);
      final now = DateTime.now();
      final noon = DateTime(now.year, now.month, now.day, 12);
      for (var d = 1; d <= 20; d++) {
        for (final h in [0, 1, 2]) {
          put('auto_backup_', noon.subtract(Duration(days: d, hours: h)));
        }
        put('invoice_backup_', noon.subtract(Duration(days: d)));
      }
      File(join(folder().path, 'auto_backup_Co_x.invoicedb.part')).writeAsStringSync('x');
      // A clock that was wrong once must not stop automatic backups.
      put('auto_backup_', now.add(const Duration(days: 400)));
      await AutoBackup.saveSchedule(const AutoBackupSchedule(every: AutoBackupEvery.hourly));

      expect(await AutoBackup.runIfDue(), isNull);
      final auto = (await BackupManager().getBackupList(defaultCompanyId))
          .where((b) => b.fileName.startsWith('auto_backup_'))
          .toList();
      expect(names().where((f) => f.startsWith('invoice_backup_')), hasLength(20));
      expect(names().where((f) => f.endsWith('.part')), isEmpty);
      // New one, yesterday's 3 and one more, the last of 4 older days; the
      // future one stays until the clock passes it.
      expect(auto, hasLength(10));
      expect(auto.map((b) => b.createdAt.toIso8601String().substring(0, 10)).toSet(),
          hasLength(8));
      expect(auto.skip(6).map((b) => b.createdAt.hour).toSet(), {12});
    });

    test('clock set back: the new backup is kept, not remade every minute', () async {
      await start();
      addTearDown(stop);
      folder().createSync(recursive: true);
      for (var d = 1; d <= 8; d++) {
        put('auto_backup_', DateTime.now().add(Duration(days: d)));
      }
      await AutoBackup.runIfDue();
      final after = names();
      expect(after, hasLength(9));
      await AutoBackup.runIfDue();
      expect(names(), after);
    });

    test('a backup made during a save holds none or all of it', () async {
      await start();
      addTearDown(stop);
      final db = await DatabaseHelper().database;
      // A photo → zip, made off the UI isolate.
      final photo = File(join(InvoiceAttachmentService.companyDir, 'i1', 'a.jpg'));
      photo.createSync(recursive: true);
      photo.writeAsStringSync('photo');
      await db.insert('settings', {'key': 'marker', 'value': 'before'});
      final save = db.transaction((txn) async {
        for (var i = 0; i < 300; i++) {
          await txn.insert('customers', {'id': 'c$i', 'name': 'x' * 2000});
        }
      });
      await AutoBackup.runIfDue();
      await save;
      expect(names(), hasLength(1), reason: 'no .part / .db copy left');
      await db.delete('customers');
      await db.delete('settings', where: "key = 'marker'");
      photo.deleteSync();

      final r = await BackupManager()
          .restoreBackup(backupPath: join(folder().path, names().single));
      expect(r.success, isTrue, reason: r.message);
      final back = await DatabaseHelper().database;
      expect((await back.rawQuery('PRAGMA integrity_check')).single.values.single, 'ok');
      expect(await back.query('settings', where: "key = 'marker'"), hasLength(1));
      expect((await back.query('customers')).length, anyOf(0, 300));
      expect(photo.readAsStringSync(), 'photo');
    });

    test('a failed backup is reported once, retried after an hour', () async {
      await start();
      addTearDown(stop);
      File(join(tmp.path, 'backups')).writeAsStringSync('in the way');
      final now = DateTime.now();
      expect(await AutoBackup.runIfDue(at: now), isNotNull); // folder not readable
      File(join(tmp.path, 'backups')).deleteSync();
      await AutoBackup.saveSchedule(const AutoBackupSchedule());
      AutoBackup.lastError = null;
      // The photo folder points at a photo that cannot be read.
      final photos = Directory(join(InvoiceAttachmentService.companyDir, 'i1'))
        ..createSync(recursive: true);
      final photo = File(join(photos.path, 'a.jpg'))..writeAsStringSync('x');
      Process.runSync('chmod', ['000', photo.path]);
      expect(await AutoBackup.runIfDue(at: now), isNotNull);
      expect(AutoBackup.lastError, isNotNull);
      expect(await AutoBackup.runIfDue(at: now.add(const Duration(minutes: 61))), isNull);
      expect(AutoBackup.lastError, isNotNull);
      expect(names(), isEmpty);
      Process.runSync('chmod', ['600', photo.path]);
      await AutoBackup.runIfDue(at: now.add(const Duration(minutes: 90)));
      expect(names(), isEmpty, reason: 'waits an hour');
      await AutoBackup.runIfDue(at: now.add(const Duration(minutes: 125)));
      expect(names(), hasLength(1));
      expect(AutoBackup.lastError, isNull);
    }, skip: Platform.isWindows);

    // A login screen stand-in: the button is "log in".
    Future<void> login(WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: Builder(
                builder: (c) => TextButton(
                    onPressed: () => maybeOfferMissedBackup(c),
                    child: const Text('log in')))),
      ));
      await tester.tap(find.text('log in'));
      await wait(tester);
    }

    testWidgets('missed: not made silently; login asks, Later waits, Back Up Now makes it',
        (tester) async {
      await tester.runAsync(() async {
        await start();
        folder().createSync(recursive: true);
        put('auto_backup_', DateTime.now().subtract(const Duration(days: 3)));
        await AutoBackup.runIfDue();
      });
      addTearDown(() => tester.runAsync(stop));
      expect(names(), hasLength(1));

      await login(tester);
      expect(find.text('Backup missed'), findsOneWidget);
      await tester.tap(find.text('Later'));
      await wait(tester);
      await tester.runAsync(() => AutoBackup.runIfDue());
      expect(names(), hasLength(1));

      await login(tester);
      await tester.tap(find.text('Back Up Now'));
      await wait(tester);
      expect(names(), hasLength(2));
      expect(find.text('Backup created successfully!'), findsOneWidget);

      await login(tester);
      expect(find.byType(AlertDialog), findsNothing);
      // The next planned time runs by itself.
      await tester.runAsync(
          () => AutoBackup.runIfDue(at: DateTime.now().add(const Duration(days: 1))));
      expect(names(), hasLength(3));
    });

    testWidgets('failed: login shows the reason', (tester) async {
      await tester.runAsync(() async {
        await start();
        await AutoBackup.problemAtLogin(); // the company is open
      });
      addTearDown(() => tester.runAsync(stop));
      AutoBackup.lastError = 'disk full';
      await login(tester);
      expect(find.text('Backup failed'), findsOneWidget);
      expect(find.textContaining('disk full'), findsOneWidget);
      await tester.tap(find.text('Back Up Now'));
      await wait(tester);
      expect(names(), hasLength(1));
      expect(AutoBackup.lastError, isNull);
    });

    testWidgets('Backup page: default daily 6 PM; each choice shows its own fields',
        (tester) async {
      await tester.runAsync(() async {
        await start();
        await AutoBackup.runIfDue();
        await (FontLoader('Real')..addFont(File('assets/fonts/Inter-Regular.ttf')
            .readAsBytes().then(ByteData.sublistView))).load();
      });
      addTearDown(() => tester.runAsync(stop));
      tester.view.physicalSize = const Size(1100, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(fontFamily: 'Real'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const BackupManagementScreen(),
      ));
      Future<void> pick(String from, String to) async {
        await tester.tap(find.text(from).hitTestable());
        await tester.pumpAndSettle();
        await tester.tap(find.text(to).hitTestable().last);
        await wait(tester);
      }

      await wait(tester);
      expect(find.text('Every day'), findsOneWidget);
      expect(find.text('6:00 PM'), findsOneWidget);
      expect(find.textContaining('Last automatic backup'), findsOneWidget);

      await pick('Every day', 'Every hour');
      expect(find.byIcon(Icons.access_time), findsNothing);
      await pick('Every hour', 'Every month');
      await pick('Day 1', 'Day 5');
      await pick('Every month', 'Every week');
      await pick('Monday', 'Friday');
      expect(find.text('6:00 PM'), findsOneWidget);
      final saved = (await tester.runAsync(AutoBackup.schedule))!;
      expect((saved.every, saved.weekday, saved.monthDay, saved.hour),
          (AutoBackupEvery.weekly, 5, 5, 18));

      await pick('Every week', 'Off');
      expect(find.byIcon(Icons.access_time), findsNothing);
    });
  });
}
