import 'package:win32_registry/win32_registry.dart';

/// Reads the Windows MachineGuid from the registry.
///
/// Split out of `machine_id.dart` so the web build never sees the
/// `win32_registry` import: `dart:ffi` is unavailable on web. Only called
/// on Windows; returns null when the key or value is missing, and the
/// caller then falls back to the device ID. The registry path is copied
/// verbatim from the original code in `machine_id.dart`.
Future<String?> readWindowsMachineGuid() async {
  try {
    final key = Registry.openPath(RegistryHive.localMachine,
        path: r'SOFTWARE\Microsoft\Cryptography');
    try {
      final guid = key.getStringValue('MachineGuid');
      if (guid != null && guid.trim().isNotEmpty) return guid;
    } finally {
      key.close();
    }
  } catch (_) {}
  return null;
}
