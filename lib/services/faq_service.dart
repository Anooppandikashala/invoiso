import 'dart:async';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:invoiso/services/backend_services.dart';
import 'package:http/http.dart' as http;
import 'package:invoiso/common/common.dart';

class FaqService {
  static const _remoteUrl = 'https://invoiso.co.in/assets/data/faq.json';
  static const _bundledAssetPath = 'assets/data/faq.json';
  static const _refreshIntervalHours = 6;

  /// Returns the FAQ data as a decoded map ({version, categories, items}):
  /// the newer of the last downloaded and the bundled copy. A new download
  /// (at most every 6h) runs in the background and shows next time; [force]
  /// waits for it.
  static Future<Map<String, dynamic>> load({bool force = false}) async {
    if (force) {
      await _refresh();
    } else {
      final last = DateTime.tryParse(
          await BackendServices.settings.getSetting(SettingKey.lastFaqFetch) ?? '');
      if (last == null ||
          DateTime.now().difference(last).inHours >= _refreshIntervalHours) {
        unawaited(_refresh());
      }
    }
    final bundled = jsonDecode(await rootBundle.loadString(_bundledAssetPath))
        as Map<String, dynamic>;
    final cached =
        _decode(await BackendServices.settings.getSetting(SettingKey.faqCache));
    int version(Map<String, dynamic> m) => (m['version'] as num?)?.toInt() ?? 0;
    return cached != null && version(cached) >= version(bundled) ? cached : bundled;
  }

  static Future<void> _refresh() async {
    try {
      final response = await http
          .get(Uri.parse(_remoteUrl))
          .timeout(const Duration(seconds: 8));
      // A login page or half a reply must not replace the saved copy.
      if (response.statusCode != 200 || _decode(response.body) == null) return;
      await BackendServices.settings.setSetting(SettingKey.faqCache, response.body);
      await BackendServices.settings.setSetting(
          SettingKey.lastFaqFetch, DateTime.now().toIso8601String());
    } catch (_) {
      // Offline: the saved or bundled copy is used.
    }
  }

  static Map<String, dynamic>? _decode(String? raw) {
    try {
      final data = jsonDecode(raw ?? '');
      return data is Map<String, dynamic> && data['items'] is List ? data : null;
    } on FormatException {
      return null;
    }
  }
}
