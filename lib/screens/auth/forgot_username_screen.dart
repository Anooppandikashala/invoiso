import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/company_info.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/services/auth/password_recovery.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/utils/reset_code_verifier.dart';

/// Forgot username (PasswordRecoveryPlan.md Part 1): the user proves one thing
/// they filled in themselves — company email, company phone or their
/// password — or, remembering none, a support response code for the
/// Installation ID; and gets the username back. Pops with the chosen username.
class ForgotUsernameScreen extends ConsumerStatefulWidget {
  const ForgotUsernameScreen({super.key});

  @override
  ConsumerState<ForgotUsernameScreen> createState() => _ForgotUsernameScreenState();
}

class _ForgotUsernameScreenState extends ConsumerState<ForgotUsernameScreen> {
  final _inputController = TextEditingController();
  UsernameProof _proof = UsernameProof.email;
  CompanyInfo? _company;
  RecoveryLockout? _lockout;
  String? _installationId;
  Duration? _lockedFor;
  Timer? _lockTimer;
  List<String>? _found;
  String? _errorMessage;
  bool _isChecking = false;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Lookups are against whichever company is selected on the login screen.
  Future<void> _load() async {
    final company = await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
    final companyId = await BackendServices.companyRegistry.getActiveCompanyId();
    final installationId =
        await BackendServices.installation.getOrCreateInstallationId();
    if (!mounted) return;
    setState(() {
      _company = company;
      _lockout = RecoveryLockout(companyId ?? '');
      _installationId = installationId;
    });
    await _refreshLock();
  }

  Future<void> _refreshLock() async {
    final left = await _lockout?.remaining();
    if (!mounted) return;
    setState(() => _lockedFor = left);
    _lockTimer?.cancel();
    if (left != null) {
      _lockTimer = Timer(const Duration(seconds: 1), _refreshLock);
    }
  }

  @override
  void dispose() {
    _lockTimer?.cancel();
    _inputController.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    final lockout = _lockout;
    if (lockout == null || _lockedFor != null) return;
    if (_inputController.text.trim().isEmpty) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.forgotUsernameFillField);
      return;
    }
    setState(() {
      _isChecking = true;
      _errorMessage = null;
    });
    final users = await ref.read(authRepositoryProvider).getAllUsers();
    final found = _proof == UsernameProof.supportCode
        ? (_installationId != null &&
                await ResetCodeVerifier.verifyResetCode(
                    installationId: _installationId!,
                    responseCode: _inputController.text)
            ? adminUsernames(users)
            : const <String>[])
        : findUsernames(_proof, _inputController.text,
            company: _company, users: users);
    if (found.isNotEmpty) {
      await lockout.reset();
    } else {
      await lockout.recordFailure();
    }
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _isChecking = false;
      _found = found.isEmpty ? null : found;
      _errorMessage = found.isEmpty
          ? (_proof == UsernameProof.supportCode
              ? l10n.authInvalidOrExpiredCode
              : l10n.forgotUsernameNoMatch)
          : null;
    });
    await _refreshLock();
  }

  String _fieldLabel(AppLocalizations l10n) => switch (_proof) {
        UsernameProof.email => l10n.forgotUsernameEmailLabel,
        UsernameProof.phone => l10n.forgotUsernamePhoneLabel,
        UsernameProof.password => l10n.forgotUsernamePasswordLabel,
        UsernameProof.supportCode => l10n.authResponseCodeLabel,
      };

  void _setProof(UsernameProof proof) => setState(() {
        _proof = proof;
        _inputController.clear();
        _errorMessage = null;
      });

  Future<void> _copyInstallationId() async {
    if (_installationId == null) return;
    await Clipboard.setData(ClipboardData(text: _installationId!));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.authInstallationIdCopied)),
    );
  }

  String _formatWait(Duration d) {
    final m = d.inMinutes;
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isPhone = screenWidth < 600;
    final cardWidth = isPhone ? screenWidth - 48 : 460.0;
    final cardPadding = isPhone ? 20.0 : 32.0;
    final companyName = _company?.name ?? '';
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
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
                        Icon(Icons.person_search_outlined,
                            color: Theme.of(context).primaryColor, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(l10n.forgotUsernameTitle,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    AppSpacing.hMedium,
                    if (_found != null) ...[
                      _buildSuccessBox(_found!.length == 1
                          ? l10n.forgotUsernameFoundOne
                          : l10n.forgotUsernameFoundMany),
                      AppSpacing.hMedium,
                      for (final name in _found!)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: SelectableText(name,
                                    style: const TextStyle(
                                        fontSize: 18, fontWeight: FontWeight.bold)),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(context, name),
                                child: Text(l10n.forgotUsernameUseThis),
                              ),
                            ],
                          ),
                        ),
                    ] else ...[
                      Text(
                        _proof == UsernameProof.supportCode
                            ? l10n.authShareInstallationId
                            : l10n.forgotUsernameIntro,
                        style: const TextStyle(fontSize: 13),
                      ),
                      if (companyName.isNotEmpty) ...[
                        AppSpacing.hSmall,
                        Text(l10n.authCompanyLine(companyName),
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      ],
                      AppSpacing.hMedium,
                      if (_proof == UsernameProof.supportCode)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(_installationId ?? l10n.authLoading,
                                    style: const TextStyle(
                                        fontFamily: 'monospace', fontSize: 17, fontWeight: FontWeight.w600)),
                              ),
                              IconButton(
                                icon: const Icon(Icons.copy, size: 18),
                                tooltip: l10n.authCopyInstallationIdTooltip,
                                onPressed:
                                    _installationId == null ? null : _copyInstallationId,
                              ),
                            ],
                          ),
                        )
                      else
                      SegmentedButton<UsernameProof>(
                        segments: [
                          ButtonSegment(
                              value: UsernameProof.email,
                              icon: const Icon(Icons.email_outlined),
                              label: Text(l10n.forgotUsernameEmailTab)),
                          ButtonSegment(
                              value: UsernameProof.phone,
                              icon: const Icon(Icons.phone_outlined),
                              label: Text(l10n.forgotUsernamePhoneTab)),
                          ButtonSegment(
                              value: UsernameProof.password,
                              icon: const Icon(Icons.lock_outline),
                              label: Text(l10n.forgotUsernamePasswordTab)),
                        ],
                        selected: {_proof},
                        onSelectionChanged: (s) => _setProof(s.first),
                      ),
                      AppSpacing.hMedium,
                      TextField(
                        controller: _inputController,
                        obscureText: _proof == UsernameProof.password && _obscure,
                        keyboardType: switch (_proof) {
                          UsernameProof.email => TextInputType.emailAddress,
                          UsernameProof.phone => TextInputType.phone,
                          UsernameProof.password => TextInputType.visiblePassword,
                          UsernameProof.supportCode => TextInputType.text,
                        },
                        onSubmitted: (_) => _check(),
                        decoration: InputDecoration(
                          labelText: _fieldLabel(l10n),
                          border: const OutlineInputBorder(),
                          suffixIcon: _proof == UsernameProof.password
                              ? IconButton(
                                  icon: Icon(_obscure
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined),
                                  onPressed: () => setState(() => _obscure = !_obscure),
                                )
                              : null,
                        ),
                      ),
                      if (_lockedFor != null) ...[
                        AppSpacing.hMedium,
                        _buildErrorBox(
                            l10n.authTooManyTries(_formatWait(_lockedFor!))),
                      ] else if (_errorMessage != null) ...[
                        AppSpacing.hMedium,
                        _buildErrorBox(_errorMessage!),
                      ],
                      AppSpacing.hXlarge,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isChecking || _lockedFor != null || _lockout == null
                              ? null
                              : _check,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 50),
                            backgroundColor: Theme.of(context).primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: _isChecking
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2),
                                )
                              : Text(l10n.forgotUsernameFindButton),
                        ),
                      ),
                      AppSpacing.hSmall,
                      Center(
                        child: TextButton(
                          onPressed: () => _setProof(_proof == UsernameProof.supportCode
                              ? UsernameProof.email
                              : UsernameProof.supportCode),
                          child: Text(_proof == UsernameProof.supportCode
                              ? l10n.forgotUsernameUseOtherLink
                              : l10n.forgotUsernameAskSupportLink),
                        ),
                      ),
                    ],
                    AppSpacing.hMedium,
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(l10n.authBackToLogin),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessBox(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green[50],
        border: Border.all(color: Colors.green[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: const TextStyle(color: Colors.green, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBox(String message) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red[50],
        border: Border.all(color: Colors.red[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: const TextStyle(color: Colors.red, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
