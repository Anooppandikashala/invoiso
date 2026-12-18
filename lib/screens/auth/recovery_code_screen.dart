import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/user.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/services/auth/password_recovery.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/services/pdf/pdf_font_service.dart';
import 'package:invoiso/utils/fs_utils.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Makes a new recovery code for [user] (PasswordRecoveryPlan.md Part 2) and
/// shows it once: Copy / Save as .txt / Print, then "I have saved this code"
/// must be ticked before Continue. The old code stops working.
class RecoveryCodeScreen extends ConsumerStatefulWidget {
  final User user;

  const RecoveryCodeScreen({super.key, required this.user});

  @override
  ConsumerState<RecoveryCodeScreen> createState() => _RecoveryCodeScreenState();
}

/// Opens [RecoveryCodeScreen]; returns when the user taps Continue.
Future<void> showRecoveryCode(BuildContext context, User user) =>
    Navigator.push(context,
        MaterialPageRoute(builder: (_) => RecoveryCodeScreen(user: user)));

/// Existing installs (D4): after an admin login with no code, ask once; "Later"
/// asks again in 7 days. Local edition only — the caller checks.
Future<void> maybeOfferRecoveryCode(BuildContext context, WidgetRef ref, User user) async {
  final codes = RecoveryCodes(ref.read(settingsRepositoryProvider));
  final companyId = await BackendServices.companyRegistry.getActiveCompanyId() ?? '';
  if (!await RecoveryCodePrompt.shouldOffer(user, codes, companyId)) return;
  if (!context.mounted) return;
  final create = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
      return AlertDialog(
        icon: const Icon(Icons.key_outlined, size: 32),
        title: Text(l10n.recoveryCodePromptTitle),
        content: Text(l10n.recoveryCodePromptBody),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.recoveryCodeLater)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.recoveryCodeCreateNow)),
        ],
      );
    },
  );
  if (create == true) {
    if (context.mounted) await showRecoveryCode(context, user);
  } else {
    await RecoveryCodePrompt.later(companyId, user.id);
  }
}

class _RecoveryCodeScreenState extends ConsumerState<RecoveryCodeScreen> {
  String? _code;
  String _companyName = '';
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _create();
  }

  Future<void> _create() async {
    final code =
        await RecoveryCodes(ref.read(settingsRepositoryProvider))
        .create(widget.user.id, actingUser: widget.user);
    final company = await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
    if (!mounted) return;
    setState(() {
      _code = code;
      _companyName = company?.name ?? '';
    });
  }

  String _text(AppLocalizations l10n) => [
        l10n.recoveryCodeFileTitle,
        if (_companyName.isNotEmpty) l10n.authCompanyLine(_companyName),
        l10n.recoveryCodeFileUsername(widget.user.username),
        l10n.recoveryCodeFileCode(_code!),
        l10n.recoveryCodeFileCreated(DateFormat('yyyy-MM-dd').format(DateTime.now())),
        '',
        l10n.recoveryCodeFileHowTo,
        l10n.recoveryCodeFilePrivate,
      ].join('\n');

  void _snack(String message) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _code!));
    if (mounted) _snack(AppLocalizations.of(context)!.recoveryCodeCopied);
  }

  Future<void> _saveTxt() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final path = await saveBytesAs(Uint8List.fromList(utf8.encode(_text(l10n))),
          dialogTitle: l10n.recoveryCodeSaveDialogTitle,
          fileName: 'invoiso-recovery-code-${widget.user.username}.txt',
          extension: 'txt');
      if (path != null && mounted) _snack(l10n.recoveryCodeSaved);
    } catch (e) {
      if (mounted) _snack(l10n.recoveryCodeSaveFailed('$e'));
    }
  }

  Future<void> _print() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _text(l10n);
    try {
      // App PDF fonts, so Hindi / Nepali / Chinese / Tibetan text prints.
      final doc = pw.Document(theme: await PdfFontService.loadTheme())
        ..addPage(pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (_) => pw.Text(text, style: const pw.TextStyle(fontSize: 14)),
        ));
      await Printing.layoutPdf(onLayout: (_) => doc.save(), name: 'invoiso-recovery-code.pdf');
    } catch (e) {
      if (mounted) _snack(l10n.recoveryCodePrintFailed('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isPhone = screenWidth < 600;
    final cardWidth = isPhone ? screenWidth - 48 : 460.0;
    final cardPadding = isPhone ? 20.0 : 32.0;
    final code = _code;
    final l10n = AppLocalizations.of(context)!;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? null
            : Colors.blue[50],
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Card(
                elevation: 8,
                color: Theme.of(context).colorScheme.surfaceContainer,
                child: Container(
                  width: cardWidth,
                  padding: EdgeInsets.all(cardPadding),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.key_outlined,
                              color: Theme.of(context).primaryColor, size: 32),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(l10n.recoveryCodeTitle,
                                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      AppSpacing.hMedium,
                      Text(
                        l10n.recoveryCodeIntro(widget.user.username),
                        style: const TextStyle(fontSize: 13),
                      ),
                      AppSpacing.hMedium,
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: code == null
                            ? const Center(child: CircularProgressIndicator())
                            : SelectableText(code,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1)),
                      ),
                      AppSpacing.hMedium,
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: code == null ? null : _copy,
                          icon: const Icon(Icons.copy, size: 18),
                          label: Text(l10n.recoveryCodeCopy),
                        ),
                      ),
                      AppSpacing.hSmall,
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: code == null ? null : _saveTxt,
                              icon: const Icon(Icons.save_alt, size: 18),
                              label: Text(l10n.recoveryCodeSaveTxt),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: code == null ? null : _print,
                              icon: const Icon(Icons.print_outlined, size: 18),
                              label: Text(l10n.actionPrint),
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.hMedium,
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber[50],
                          border: Border.all(color: Colors.amber[300]!),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          l10n.recoveryCodeWarning,
                          style: TextStyle(fontSize: 13, color: Colors.amber[900]),
                        ),
                      ),
                      AppSpacing.hSmall,
                      CheckboxListTile(
                        value: _saved,
                        onChanged: code == null
                            ? null
                            : (v) => setState(() => _saved = v ?? false),
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(l10n.recoveryCodeSavedCheckbox),
                      ),
                      AppSpacing.hMedium,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _saved ? () => Navigator.pop(context) : null,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(l10n.recoveryCodeContinue),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
