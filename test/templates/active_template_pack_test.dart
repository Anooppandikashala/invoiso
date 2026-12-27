import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/services/licensing/licence_service.dart';
import 'package:invoiso/services/templates/active_template_pack.dart';
import 'package:invoiso/services/templates/template_pack.dart';
import 'package:invoiso/services/templates/template_pack_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Licences extends LicenceService {
  TemplateAccess access = TemplateAccess.locked;

  @override
  Future<TemplateAccess> accessFor(String templateId) async => access;
}

Uint8List _pack({String id = 'gst-tax-invoice', bool free = false, int minEngine = 2}) =>
    Uint8List.fromList(utf8.encode('INVDEV1\n${jsonEncode({
          'manifest': {'templateId': id, 'name': 'GST', 'version': 1, 'free': free, 'minEngine': minEngine},
          'layout': {'engine': 2, 'layout': [{'type': 'text', 'value': 'Hi'}]},
        })}'));

void main() {
  const dev = DevPackDecoder(NoPackDecoder(), enabled: true);
  late Directory dir;
  late TemplatePackStore store;
  late _Licences licences;

  Future<ActiveTemplatePack?> load(String? id, {TemplatePackDecoder decoder = dev}) =>
      loadActiveTemplatePack(id, store: store, decoder: decoder, licences: licences);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    dir = await Directory.systemTemp.createTemp('active-pack');
    store = TemplatePackStore(decoder: dev, baseDir: () async => dir, isLicensed: (_) async => true);
    licences = _Licences();
  });
  tearDown(() => dir.delete(recursive: true));

  test('no template set → built-in', () async {
    expect(await load(null), isNull);
    expect(await load(''), isNull);
  });

  test('licence decides: open prints clean, pending watermarked, locked not used; free always works', () async {
    await store.install(_pack());
    licences.access = TemplateAccess.open;
    final licensed = await load('gst-tax-invoice');
    expect(licensed!.layout['engine'], 2);
    expect(licensed.overlayText, isNull);

    licences.access = TemplateAccess.verificationPending;
    expect((await load('gst-tax-invoice'))!.overlayText, 'LICENCE VERIFICATION PENDING');

    // No valid licence / trial ended: not used at all (built-in template prints).
    licences.access = TemplateAccess.locked;
    expect(await load('gst-tax-invoice'), isNull);

    await store.install(_pack(id: 'teal-services', free: true));
    expect((await load('teal-services'))!.overlayText, isNull); // free: never locked
  });

  test('falls back to built-in: missing file, no decoder, needs newer engine', () async {
    expect(await load('gst-tax-invoice'), isNull);

    await store.install(_pack());
    expect(await load('gst-tax-invoice', decoder: const NoPackDecoder()), isNull);

    // A file that slipped past install (e.g. restored from a backup).
    File('${dir.path}/templates/gst-tax-invoice.invoiso').writeAsBytesSync(_pack(minEngine: 99));
    expect(await load('gst-tax-invoice'), isNull);
  });

  test('logs name the template and the reason, never its content (§9.5b #6)', () async {
    licences.access = TemplateAccess.open;
    final logs = <String>[];
    final original = debugPrint;
    debugPrint = (String? m, {int? wrapWidth}) => logs.add(m ?? '');
    addTearDown(() => debugPrint = original);

    final secret = Uint8List.fromList(utf8.encode('INVDEV1\n${jsonEncode({
          'manifest': {'templateId': 'gst-tax-invoice', 'name': 'GST', 'version': 1, 'minEngine': 99},
          'layout': {'engine': 2, 'layout': [{'type': 'text', 'value': 'SECRET-LAYOUT'}]},
        })}'));
    await store.install(_pack());
    File('${dir.path}/templates/gst-tax-invoice.invoiso').writeAsBytesSync(secret);
    expect(await load('gst-tax-invoice'), isNull); // needs newer engine
    File('${dir.path}/templates/gst-tax-invoice.invoiso').writeAsBytesSync(utf8.encode('INVDEV1\n{SECRET-LAYOUT'));
    expect(await load('gst-tax-invoice'), isNull); // not genuine

    expect(logs, isNotEmpty);
    expect(logs.every((l) => l.contains('gst-tax-invoice')), isTrue);
    expect(logs.any((l) => l.contains('SECRET-LAYOUT')), isFalse);
  });

  test('a file that is not the selected template is not used', () async {
    await store.install(_pack());
    File('${dir.path}/templates/gst-tax-invoice.invoiso').writeAsBytesSync(_pack(id: 'other-template'));
    expect(await load('gst-tax-invoice'), isNull);
  });

  test('page sizes: A5 from variants, any other size prints A4', () {
    const a4 = {'font': 'mono', 'page': {'size': 'a4'}, 'layout': ['A4']};
    const plain = ActiveTemplatePack('t', a4, null);
    expect(plain.pageSizes, [PageSize.a4]);
    expect(plain.layoutFor('a5'), a4);

    const both = ActiveTemplatePack('t', {
      ...a4,
      'variants': {'a5': {'page': {'size': 'a5'}, 'layout': ['A5']}},
    }, null);
    expect(both.pageSizes, [PageSize.a4, PageSize.a5]);
    final a5 = both.layoutFor('a5');
    expect(a5['page'], {'size': 'a5'});
    expect(a5['layout'], ['A5']);
    expect(a5['font'], 'mono'); // not in the variant: from the A4 layout
    for (final other in [null, 'a4', 'a6', 'bad']) {
      expect(both.layoutFor(other)['layout'], ['A4']);
    }
  });
}
