// N2: supplier CSV dedup — phone normalisation in findDuplicate, the
// in-file dedup keys (incl. the lowercased name), and the match priority
// (GSTIN, then email, then phone). findDuplicate runs against the real
// schema on an in-memory sqflite_common_ffi database via the
// DatabaseHelper.setTestDatabase seam; the in-file keys are covered
// through the pure SupplierService.inFileDedupKeys helper the screen
// calls (the screen's _importCsv itself has no seam worth pumping).
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/supplier_service.dart';
import 'package:invoiso/models/supplier.dart';

void main() {
  group('normalizePhone', () {
    test('spaces, dashes, brackets and dots are stripped', () {
      expect(SupplierService.normalizePhone('+91 98765 43210'), '9876543210');
      expect(SupplierService.normalizePhone('98765-43210'), '9876543210');
      expect(SupplierService.normalizePhone('(98765) 43210'), '9876543210');
      expect(SupplierService.normalizePhone('98765.43210'), '9876543210');
      expect(SupplierService.normalizePhone('9876543210'), '9876543210');
    });

    test('a leading 91 country code is dropped, with or without +', () {
      expect(SupplierService.normalizePhone('919876543210'), '9876543210');
      expect(SupplierService.normalizePhone('+919876543210'), '9876543210');
    });

    test('a leading trunk 0 is NOT stripped', () {
      expect(SupplierService.normalizePhone('080 12345678'), '08012345678');
    });

    test('blank stays blank', () {
      expect(SupplierService.normalizePhone(''), '');
      expect(SupplierService.normalizePhone('   '), '');
    });
  });

  group('inFileDedupKeys', () {
    test('the same phone in different formats gives the same key', () {
      final a = SupplierService.inFileDedupKeys(
          name: 'Ravi Traders', gstin: '', phone: '+91 98765 43210', email: '');
      final b = SupplierService.inFileDedupKeys(
          name: 'Ravi Traders', gstin: '', phone: '9876543210', email: '');
      expect(a.where((k) => k.startsWith('p:')), b.where((k) => k.startsWith('p:')));
    });

    test('name-only duplicates share a key', () {
      final a = SupplierService.inFileDedupKeys(
          name: 'Ravi Traders', gstin: '', phone: '', email: '');
      final b = SupplierService.inFileDedupKeys(
          name: 'ravi traders', gstin: '', phone: '', email: '');
      expect(a, contains('n:ravi traders'));
      expect(a.where((k) => k.startsWith('n:')), b.where((k) => k.startsWith('n:')));
    });

    test('different names give different name keys', () {
      final a = SupplierService.inFileDedupKeys(
          name: 'Ravi Traders', gstin: '', phone: '', email: '');
      final b = SupplierService.inFileDedupKeys(
          name: 'Sharma Traders', gstin: '', phone: '', email: '');
      expect(a.where((k) => k.startsWith('n:')),
          isNot(b.where((k) => k.startsWith('n:'))));
    });

    test('blank or separator-only phone yields no phone key', () {
      final keys = SupplierService.inFileDedupKeys(
          name: 'Ravi Traders', gstin: '', phone: '---', email: '');
      expect(keys.where((k) => k.startsWith('p:')), isEmpty);
      expect(keys, contains('n:ravi traders'));
    });
  });

  group('findDuplicate', () {
    late Database db;

    setUpAll(() {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    });

    setUp(() async {
      db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(
          version: DatabaseHelper().dbVersion,
          onCreate: (d, v) => DatabaseHelper().createDbForTest(d, v),
        ),
      );
      DatabaseHelper.setTestDatabase(db);
    });

    tearDown(() async {
      DatabaseHelper.setTestDatabase(null);
      await db.close();
    });

    Supplier supplier(String id,
        {String name = 'Supplier',
        String gstin = '',
        String phone = '',
        String email = ''}) =>
        Supplier(id: id, name: name, gstin: gstin, phone: phone, email: email);

    test('stored plain number matches +91 / dashed spellings', () async {
      await SupplierService.insertSupplier(
          supplier('s1', phone: '9876543210'));
      expect((await SupplierService.findDuplicate('', '+91 98765 43210', ''))?.id, 's1');
      expect((await SupplierService.findDuplicate('', '98765-43210', ''))?.id, 's1');
      expect((await SupplierService.findDuplicate('', '(98765) 43210', ''))?.id, 's1');
    });

    test('stored +91 number matches the plain spelling', () async {
      await SupplierService.insertSupplier(
          supplier('s2', phone: '+91 98765 43210'));
      expect((await SupplierService.findDuplicate('', '9876543210', ''))?.id, 's2');
      expect((await SupplierService.findDuplicate('', '919876543210', ''))?.id, 's2');
    });

    test('GSTIN wins when fields point at different suppliers', () async {
      await SupplierService.insertSupplier(supplier('a',
          gstin: '27ABCDE1234F1Z5', phone: '1111111111', email: 'a@example.com'));
      await SupplierService.insertSupplier(supplier('b',
          gstin: '29FGHIJ5678K2Z6', phone: '2222222222', email: 'b@example.com'));
      // GSTIN of A, phone + email of B → A.
      final hit = await SupplierService.findDuplicate(
          '27ABCDE1234F1Z5', '2222222222', 'b@example.com');
      expect(hit?.id, 'a');
    });

    test('email beats phone when they point at different suppliers',
        () async {
      await SupplierService.insertSupplier(supplier('a',
          gstin: '27ABCDE1234F1Z5', phone: '1111111111', email: 'a@example.com'));
      await SupplierService.insertSupplier(supplier('b',
          gstin: '29FGHIJ5678K2Z6', phone: '2222222222', email: 'b@example.com'));
      // Phone of A, email of B → B.
      final hit = await SupplierService.findDuplicate(
          '', '1111111111', 'b@example.com');
      expect(hit?.id, 'b');
      // Phone alone still matches.
      expect((await SupplierService.findDuplicate('', '1111111111', ''))?.id, 'a');
    });

    test('blank values never match, and GSTIN matches case-insensitively',
        () async {
      await SupplierService.insertSupplier(
          supplier('s1', gstin: '27abcde1234f1z5', phone: '9876543210'));
      expect(await SupplierService.findDuplicate('', '', ''), isNull);
      expect((await SupplierService.findDuplicate('27ABCDE1234F1Z5', '', ''))?.id, 's1');
      expect(await SupplierService.findDuplicate('', '0000000000', ''), isNull);
    });

    test('soft-deleted suppliers do not match', () async {
      await SupplierService.insertSupplier(
          supplier('s1', gstin: '27ABCDE1234F1Z5', phone: '9876543210'));
      await SupplierService.softDeleteSupplier('s1');
      expect(await SupplierService.findDuplicate('27ABCDE1234F1Z5', '', ''), isNull);
      expect(await SupplierService.findDuplicate('', '9876543210', ''), isNull);
    });
  });
}
