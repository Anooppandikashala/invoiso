// Product CSV import / export of the MRP column (MrpColumnPlan.md, Issues.md
// #136): export writes it, import reads it (blank = none), an overwrite from
// a CSV without the mrp column keeps the stored MRP, and an invalid MRP skips
// the row. Drives the real Products screen with a fake file picker; same ffi
// sqflite harness as product_form_test.dart.
import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/database/product_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/product.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/screens/product_management_screen_v2.dart';

/// Hands the screen [pickPath] as the chosen CSV; "Save As" goes to [savePath].
class _FakeFilePicker extends FilePicker {
  _FakeFilePicker({this.pickPath, this.savePath});

  final String? pickPath;
  final String? savePath;

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async =>
      FilePickerResult([
        PlatformFile(
            name: 'products.csv',
            size: File(pickPath!).lengthSync(),
            path: pickPath),
      ]);

  @override
  Future<String?> saveFile({
    String? dialogTitle,
    String? fileName,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Uint8List? bytes,
    bool lockParentWindow = false,
  }) async =>
      savePath;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tmp;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    tmp = Directory.systemTemp.createTempSync('invoiso_product_csv_mrp_test');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (call) async => tmp.path);
  });

  tearDownAll(() async {
    await DatabaseHelper().close();
    tmp.deleteSync(recursive: true);
  });

  var dbCounter = 0;
  setUp(() async {
    await DatabaseHelper().switchToFile('product_csv_mrp_${dbCounter++}.db');
  });

  final admin =
      User(id: 'u1', username: 'admin', password: '', userType: 'admin');

  // DB and file work is real I/O — let it finish outside the fake clock.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
          () => Future.delayed(const Duration(milliseconds: 40)));
      await tester.pump();
    }
  }

  Future<void> pumpScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(2400, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ProviderScope(
      overrides: sqliteRepositoryOverrides,
      child: MaterialApp(
        // Desktop-size tap targets (tests default to Android padding).
        theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ProductManagementScreenV2(user: admin)),
      ),
    ));
    await settle(tester);
  }

  Future<void> seed(WidgetTester tester, String name, double? mrp) =>
      tester.runAsync(() async {
        final p = Product(
            id: 'id-$name', name: name, description: '', price: 100,
            stock: 5, hsncode: '', tax_rate: 0);
        await ProductService.insertProduct(p);
        await ProductService.upsertProductMetadata(
            ProductMetadata(productId: p.id, batchNumber: 'B-1', mrp: mrp));
      }).then((_) {});

  Future<ProductMetadata?> metaOf(WidgetTester tester, String name) async {
    ProductMetadata? meta;
    await tester.runAsync(() async {
      final p = await ProductService.findDuplicateByName(name);
      meta = p == null ? null : await ProductService.getProductMetadata(p.id);
    });
    return meta;
  }

  // Import [csv] through the screen; [overwrite] ticks "Overwrite All".
  Future<void> importCsv(WidgetTester tester, String csv,
      {bool overwrite = false}) async {
    final file = File('${tmp.path}/import_${dbCounter}_${csv.hashCode}.csv')
      ..writeAsStringSync(csv);
    FilePicker.platform = _FakeFilePicker(pickPath: file.path);
    await tester.tap(find.text('Import'));
    await settle(tester);
    await tester.tap(find.text('Choose File'));
    await settle(tester);
    if (overwrite) {
      await tester.tap(find.text('Overwrite All'));
      await tester.pump();
    }
    await tester.tap(find.textContaining(RegExp(r'^Import \d+$')));
    await settle(tester);
  }

  testWidgets('export writes the mrp column', (tester) async {
    await seed(tester, 'Vet Tonic', 149.5);
    await seed(tester, 'No MRP Item', null);
    final out = '${tmp.path}/export_$dbCounter.csv';
    FilePicker.platform = _FakeFilePicker(savePath: out);
    await pumpScreen(tester);

    await tester.tap(find.text('Export'));
    await settle(tester);

    late List<String> lines;
    await tester.runAsync(() async {
      lines = const LineSplitter()
          .convert((await File(out).readAsString()).replaceFirst('\uFEFF', ''));
    });
    final header = lines.first.split(',').map((h) => h.replaceAll('"', '')).toList();
    final mrpCol = header.indexOf('mrp');
    expect(mrpCol, greaterThanOrEqualTo(0));
    String mrpOf(String name) => lines
        .firstWhere((l) => l.contains(name))
        .split(',')[mrpCol]
        .replaceAll('"', '');
    expect(mrpOf('Vet Tonic'), '149.5');
    expect(mrpOf('No MRP Item'), '');
  });

  testWidgets('import reads mrp; blank = none', (tester) async {
    await pumpScreen(tester);
    await importCsv(tester, 'name,price,mrp\nVet Tonic,100,149.50\nSyringe,10,\n');

    expect((await metaOf(tester, 'Vet Tonic'))?.mrp, 149.5);
    expect((await metaOf(tester, 'Syringe'))?.mrp, isNull);
  });

  testWidgets('overwrite from a CSV without the mrp column keeps the stored MRP',
      (tester) async {
    await seed(tester, 'Vet Tonic', 149.5);
    await pumpScreen(tester);
    await importCsv(tester, 'name,price\nVet Tonic,120\n', overwrite: true);

    final meta = await metaOf(tester, 'Vet Tonic');
    expect(meta?.mrp, 149.5);
    expect(meta?.batchNumber, 'B-1');
    late Product? p;
    await tester.runAsync(
        () async => p = await ProductService.findDuplicateByName('Vet Tonic'));
    expect(p?.price, 120, reason: 'the overwrite itself happened');
  });

  testWidgets('overwrite with a blank mrp cell clears it; a new value replaces it',
      (tester) async {
    await seed(tester, 'Vet Tonic', 149.5);
    await seed(tester, 'Syringe', 12);
    await pumpScreen(tester);
    await importCsv(tester, 'name,price,mrp\nVet Tonic,100,\nSyringe,10,15\n',
        overwrite: true);

    expect((await metaOf(tester, 'Vet Tonic'))?.mrp, isNull);
    expect((await metaOf(tester, 'Syringe'))?.mrp, 15);
  });

  testWidgets('invalid MRP skips the row with an error; others import',
      (tester) async {
    await pumpScreen(tester);
    final file = File('${tmp.path}/invalid_$dbCounter.csv')
      ..writeAsStringSync('name,price,mrp\nBad One,10,abc\nNegative,10,-5\nGood One,10,20\n');
    FilePicker.platform = _FakeFilePicker(pickPath: file.path);
    await tester.tap(find.text('Import'));
    await settle(tester);
    await tester.tap(find.text('Choose File'));
    await settle(tester);

    // Preview: both bad rows listed as skipped, only the good one counted.
    expect(find.textContaining('abc'), findsOneWidget);
    expect(find.textContaining('-5'), findsOneWidget);
    expect(find.text('Import 1'), findsOneWidget);
    await tester.tap(find.text('Import 1'));
    await settle(tester);

    expect((await metaOf(tester, 'Good One'))?.mrp, 20);
    await tester.runAsync(() async {
      expect(await ProductService.findDuplicateByName('Bad One'), isNull);
      expect(await ProductService.findDuplicateByName('Negative'), isNull);
    });
  });
}
