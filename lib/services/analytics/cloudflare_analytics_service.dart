import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:invoiso/common/app_config.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/services/backend_services.dart';

class CloudflareAnalyticsService {
  /// Cached copy of the `analyticsEnabled` setting (default off). The
  /// dashboard reads the setting at session start and calls
  /// [setAnalyticsEnabled]; the Settings toggle updates it live, so
  /// flipping the toggle takes effect without a restart. The heartbeat is
  /// never sent while this is false, so with the toggle off no HTTP call
  /// is made at all.
  static bool _analyticsEnabled = false;
  static bool get analyticsEnabled => _analyticsEnabled;
  static void setAnalyticsEnabled(bool value) {
    _analyticsEnabled = value;
  }

  static Future<void> sendHeartbeat({http.Client? client}) async {
    // No analytics on web: Platform.operatingSystem throws there, and
    // the web app never reaches a real session anyway (see the
    // web-startup guard in main.dart).
    if (kIsWeb) return;
    // Opt-in only — off by default (privacy-first). Web never sends
    // regardless of the setting (the kIsWeb guard above).
    if (!_analyticsEnabled) return;
    try {
      final installationId =
      await BackendServices.installation.getOrCreateInstallationId();

      final doPost = client?.post ?? http.post;
      await doPost(
        Uri.parse(_heartbeatUrl),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "installationId": installationId,
          "platform": Platform.operatingSystem,
          "appVersion": AppConfig.version,
        }),
      ).timeout(const Duration(seconds: 5));
    } catch (e) {
      if(kDebugMode) {
        debugPrint("Analytics heartbeat failed: $e");
      }
    }
  }

  static const _heartbeatUrl = AnalyticsConfig.heartbeatUrl;
}
