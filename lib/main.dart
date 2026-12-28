import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/common/app_config.dart';
import 'package:invoiso/common/setting_key.dart';
import 'package:invoiso/database/company_registry_service.dart';
import 'package:invoiso/database/database_helper.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/locale_provider.dart';
import 'package:invoiso/providers/purchase_bills_settings_provider.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/providers/sqlite_repository_overrides.dart';
import 'package:invoiso/providers/theme_provider.dart';
import 'package:invoiso/theme/app_theme.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_info_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_installation_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_attachment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_company_registry_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_return_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_invoice_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_payment_repository.dart';
import 'package:invoiso/repositories/sqlite/sqlite_settings_repository.dart';
import 'package:invoiso/screens/splash_screen.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/utils/app_logger.dart';
import 'package:invoiso/utils/startup_platform.dart';
import 'package:invoiso/utils/window_title.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

Future<void> main() async {
  // Set up error handlers BEFORE runApp
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    if (kDebugMode) {
      debugPrint('[PlatformDispatcher] Unhandled error: $error');
      debugPrint('Stack: $stack');
    }
    return true;
  };

  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Material(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              kDebugMode ? details.exceptionAsString() : 'Please restart the app.',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  };

  // Web has no database path yet (sqflite FFI is desktop-only), so the
  // app must not proceed to the company registry, DatabaseHelper, or
  // BackendServices.configure — every one of those would fail on web.
  // Show an honest not-ready screen instead. This stops the blank startup
  // crash only; full web support still needs a web database path (a
  // separate decision for the maintainer) — the web app does not work
  // beyond this screen.
  final startupPlatform = StartupPlatform.current();
  if (startupPlatform.showWebPlaceholder) {
    WidgetsFlutterBinding.ensureInitialized();
    runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WebNotReadyScreen(),
    ));
    return;
  }

  if (startupPlatform.useFfiDatabase) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  WidgetsFlutterBinding.ensureInitialized();
  registerFallbackNumberSymbols();
  await CompanyRegistryService.ensureDefaultCompanyRegistered();
  DatabaseHelper().setActiveFileNameBeforeFirstOpen(
      await CompanyRegistryService.getActiveCompanyDbFileName());
  // A database that can't be opened must not stop the window from showing:
  // the splash screen opens it again and shows the error with Retry.
  try {
    await CompanyRegistryService.nameActiveDbIfMissing();
  } catch (e, stack) {
    AppLogger.e('main', 'Opening the database failed', e, stack);
  }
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

  if (startupPlatform.useWindowManager) {
    await windowManager.ensureInitialized();

    const WindowOptions options = WindowOptions(
      minimumSize: Size(600, 400),
      center: true,
      backgroundColor: Colors.white,
      titleBarStyle: TitleBarStyle.normal,
    );

    windowManager.waitUntilReadyToShow(options, () async {
      await windowManager.center();
      await windowManager.show();
      await windowManager.focus();
    });

    try {
      await refreshWindowTitle();
    } catch (e, stack) {
      AppLogger.e('main', 'Window title failed', e, stack);
    }
  }

  runApp(ProviderScope(
    overrides: sqliteRepositoryOverrides,
    child: const MyApp()
  ));
}

/// Shown on web instead of the real app: there is no web database path
/// yet, so the app cannot start. Honest placeholder, not web support.
class WebNotReadyScreen extends StatelessWidget {
  const WebNotReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            "Invoiso on the web isn't ready yet — use the Windows, Linux or macOS app",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
    _loadAppSettings();
  }

  // Errors ignored: the splash screen reports a database that can't be opened.
  void _loadAppSettings() => Future.wait([
        _loadThemeMode(),
        _loadAppLocale(),
        _loadPurchaseBillsAndSuppliersEnabled(),
      ]).ignore();

  Future<void> _loadThemeMode() async {
    final key = await ref.read(settingsRepositoryProvider).getThemeMode();
    if (!mounted) return;
    ref.read(themeModeProvider.notifier).state = themeModeFromKey(key);
  }

  Future<void> _loadAppLocale() async {
    final key = await ref.read(settingsRepositoryProvider).getAppLocale();
    if (!mounted) return;
    applyAppLocale(ref, localeFromKey(key));
  }

  Future<void> _loadPurchaseBillsAndSuppliersEnabled() async {
    final value = await ref
        .read(settingsRepositoryProvider)
        .getSetting(SettingKey.enablePurchaseBillsAndSuppliers);
    if (!mounted) return;
    ref.read(enablePurchaseBillsAndSuppliersProvider.notifier).state =
        value == 'true';
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      title: AppConfig.name,
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        FallbackLocalizationsDelegate<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
        FallbackLocalizationsDelegate<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
        FallbackLocalizationsDelegate<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
      ],
      home: SplashScreen(onRecovered: () {
        _loadAppSettings();
        refreshWindowTitle();
      }),
    );
  }
}
