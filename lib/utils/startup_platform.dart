import 'dart:io';

import 'package:flutter/foundation.dart';

/// Pure, unit-testable platform-routing decisions for app startup.
///
/// The real platform values come from [StartupPlatform.current]; tests
/// construct instances directly with explicit parameters, because `kIsWeb`
/// is compile-time and cannot be flipped inside a `flutter test`.
///
/// What each decision means:
/// * [showWebPlaceholder] — on web there is no database path yet
///   (sqflite / sqflite_common_ffi are desktop-only), so the app must not
///   proceed to the company registry, `DatabaseHelper`, or
///   `BackendServices.configure`; it shows an honest not-ready screen
///   instead. This stops the blank startup crash only — full web support
///   still needs a web database path (a separate decision for the
///   maintainer), so nothing here claims the web app works.
/// * [useFfiDatabase] — mirrors the pre-guard behaviour: every
///   non-Android, non-web platform initialises sqflite FFI.
/// * [useWindowManager] — only Windows, Linux and macOS get the
///   window-manager setup.
class StartupPlatform {
  const StartupPlatform({
    required this.isWeb,
    required this.isAndroid,
    required this.isDesktop,
  });

  /// Reads the real platform. Safe to call on web: `Platform` is never
  /// touched when `kIsWeb` is true (its getters throw on web).
  factory StartupPlatform.current() {
    if (kIsWeb) {
      return const StartupPlatform(
        isWeb: true,
        isAndroid: false,
        isDesktop: false,
      );
    }
    return StartupPlatform(
      isWeb: false,
      isAndroid: Platform.isAndroid,
      isDesktop:
          Platform.isWindows || Platform.isLinux || Platform.isMacOS,
    );
  }

  final bool isWeb;
  final bool isAndroid;
  final bool isDesktop;

  bool get showWebPlaceholder => isWeb;

  bool get useFfiDatabase => !isWeb && !isAndroid;

  bool get useWindowManager => !isWeb && isDesktop;
}
