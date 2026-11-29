// Unit tests for the startup platform routing (lib/utils/startup_platform.dart).
//
// The helper takes explicit parameters because kIsWeb is compile-time and
// cannot be flipped inside a flutter test; the routing itself is pure.
import 'package:flutter_test/flutter_test.dart';
import 'package:invoiso/utils/startup_platform.dart';

void main() {
  group('StartupPlatform', () {
    test('web shows the placeholder and uses neither FFI nor windowManager',
        () {
      const platform = StartupPlatform(
        isWeb: true,
        isAndroid: false,
        isDesktop: false,
      );
      expect(platform.showWebPlaceholder, isTrue);
      expect(platform.useFfiDatabase, isFalse);
      expect(platform.useWindowManager, isFalse);
    });

    test('Android uses neither FFI nor windowManager and no placeholder',
        () {
      const platform = StartupPlatform(
        isWeb: false,
        isAndroid: true,
        isDesktop: false,
      );
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isFalse);
      expect(platform.useWindowManager, isFalse);
    });

    test('Windows uses FFI and windowManager', () {
      const platform = StartupPlatform(
        isWeb: false,
        isAndroid: false,
        isDesktop: true,
      );
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isTrue);
      expect(platform.useWindowManager, isTrue);
    });

    test('Linux uses FFI and windowManager', () {
      const platform = StartupPlatform(
        isWeb: false,
        isAndroid: false,
        isDesktop: true,
      );
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isTrue);
      expect(platform.useWindowManager, isTrue);
    });

    test('macOS uses FFI and windowManager', () {
      const platform = StartupPlatform(
        isWeb: false,
        isAndroid: false,
        isDesktop: true,
      );
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isTrue);
      expect(platform.useWindowManager, isTrue);
    });

    test('other non-desktop, non-Android platforms use FFI but no windowManager',
        () {
      const platform = StartupPlatform(
        isWeb: false,
        isAndroid: false,
        isDesktop: false,
      );
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isTrue);
      expect(platform.useWindowManager, isFalse);
    });

    test('current() on this (Linux) test host reports desktop with FFI',
        () {
      final platform = StartupPlatform.current();
      expect(platform.isWeb, isFalse);
      expect(platform.isAndroid, isFalse);
      expect(platform.isDesktop, isTrue);
      expect(platform.showWebPlaceholder, isFalse);
      expect(platform.useFfiDatabase, isTrue);
      expect(platform.useWindowManager, isTrue);
    });
  });
}
