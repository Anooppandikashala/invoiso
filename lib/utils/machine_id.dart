import 'dart:convert';
import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

import 'machine_id_registry_stub.dart'
    if (dart.library.io) 'machine_id_registry.dart';

/// Salted SHA-256 of this device's machine ID, formatted like a UUID.
///
/// Stable across app reinstalls on the same device, different on another
/// device. The raw machine ID never leaves this function, so the result is
/// safe to send to analytics. Returns null when no machine ID is available.
/// On web there is no machine ID, so it returns null there too; both
/// callers persist a random fallback then, so a web install still gets a
/// stable per-browser identity.
Future<String?> machineIdHash() async {
  try {
    final raw = (await _rawMachineId())?.trim() ?? '';
    if (raw.isEmpty) return null;
    final hex = sha256.convert(utf8.encode('$raw:invoiso')).toString();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20, 32)}';
  } catch (_) {
    return null;
  }
}

Future<String?> _rawMachineId() async {
  // Web has no machine ID. Return null early: `Platform` getters throw on
  // web, and both callers of `machineIdHash()` already persist a random
  // fallback when it returns null, so a web install still gets a stable
  // per-browser identity without any storage code here.
  if (kIsWeb) return null;
  final info = DeviceInfoPlugin();
  if (Platform.isWindows) {
    // MachineGuid is set when Windows is installed and is always there, so the
    // licence activation code never changes on this PC. SQMClient MachineId
    // (created by telemetry, missing on some setups) is only the fallback.
    final guid = await readWindowsMachineGuid();
    if (guid != null && guid.trim().isNotEmpty) return guid;
    return (await info.windowsInfo).deviceId;
  }
  if (Platform.isLinux) return (await info.linuxInfo).machineId;
  if (Platform.isMacOS) return (await info.macOsInfo).systemGUID;
  if (Platform.isAndroid) return const AndroidId().getId();
  if (Platform.isIOS) return (await info.iosInfo).identifierForVendor;
  return null;
}
