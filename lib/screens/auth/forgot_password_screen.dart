import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:invoiso/common/constants.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/providers/repositories.dart';
import 'package:invoiso/screens/auth/recovery_code_screen.dart';
import 'package:invoiso/services/auth/password_recovery.dart';
import 'package:invoiso/services/backend_services.dart';
import 'package:invoiso/utils/reset_code_verifier.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _usernameController = TextEditingController();
  final _responseCodeController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _installationId;
  String? _companyName;
  String? _verifiedUserId;
  bool _codeJustVerified = false;
  String? _verifiedUsername;
  bool _isVerifying = false;
  bool _isSubmitting = false;
  bool _obscurePassword = true;
  String? _errorMessage;
  // PasswordRecoveryPlan.md Part 2: admin's own recovery code (default) or the
  // support response code for the Installation ID.
  bool _useRecoveryCode = true;
  bool _verifiedByRecoveryCode = false;
  RecoveryLockout? _lockout;
  Duration? _lockedFor;
  Timer? _lockTimer;

  @override
  void initState() {
    super.initState();
    _loadInstallationId();
    _loadCompanyName();
    _loadLockout();
  }

  // Same wrong-try waits (D6) and counter as Forgot username, per company.
  Future<void> _loadLockout() async {
    final companyId = await BackendServices.companyRegistry.getActiveCompanyId();
    if (!mounted) return;
    _lockout = RecoveryLockout(companyId ?? '');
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

  String _formatWait(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  Future<void> _loadInstallationId() async {
    final id = await BackendServices.installation.getOrCreateInstallationId();
    if (!mounted) return;
    setState(() => _installationId = id);
  }

  // Whichever company is currently active is whose `users` table the
  // username below gets looked up against — surfaced here so it's obvious
  // which company's login is about to be reset (relevant once more than one
  // company is registered on this device).
  Future<void> _loadCompanyName() async {
    final info = await ref.read(companyInfoRepositoryProvider).getCompanyInfo();
    if (!mounted) return;
    setState(() => _companyName = info?.name);
  }

  @override
  void dispose() {
    _lockTimer?.cancel();
    _usernameController.dispose();
    _responseCodeController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _copyInstallationId() async {
    if (_installationId == null) return;
    await Clipboard.setData(ClipboardData(text: _installationId!));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.authInstallationIdCopied)),
    );
  }

  Future<void> _verifyCode() async {
    final username = _usernameController.text.trim();
    final responseCode = _responseCodeController.text.trim();

    setState(() => _errorMessage = null);

    if (username.isEmpty || responseCode.isEmpty) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.forgotPasswordEnterUsernameAndResponse);
      return;
    }
    if (_installationId == null) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.forgotPasswordStillLoading);
      return;
    }

    setState(() => _isVerifying = true);

    final user = await ref.read(authRepositoryProvider).getUserByUsername(username);
    final valid = await ResetCodeVerifier.verifyResetCode(
      installationId: _installationId!,
      responseCode: responseCode,
    );

    if (!mounted) return;
    setState(() => _isVerifying = false);

    if (user == null || !valid) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.authInvalidOrExpiredCode);
      return;
    }

    setState(() => _codeJustVerified = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    setState(() {
      _verifiedUserId = user.id;
      _verifiedUsername = user.username;
    });
  }

  Future<void> _verifyRecoveryCode() async {
    final lockout = _lockout;
    if (lockout == null || _lockedFor != null) return;
    final username = _usernameController.text.trim();
    final code = _responseCodeController.text.trim();

    setState(() => _errorMessage = null);

    if (username.isEmpty || code.isEmpty) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.forgotPasswordEnterUsernameAndRecovery);
      return;
    }

    setState(() => _isVerifying = true);

    final user = await ref.read(authRepositoryProvider).getUserByUsername(username);
    final valid = user != null &&
        user.isAdmin() &&
        await RecoveryCodes(ref.read(settingsRepositoryProvider)).verify(user.id, code);
    if (valid) {
      await lockout.reset();
    } else {
      await lockout.recordFailure();
    }

    if (!mounted) return;
    setState(() => _isVerifying = false);

    if (!valid) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.forgotPasswordWrongRecovery);
      await _refreshLock();
      return;
    }

    setState(() => _codeJustVerified = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    setState(() {
      _verifiedUserId = user.id;
      _verifiedUsername = user.username;
      _verifiedByRecoveryCode = true;
    });
  }

  void _setUseRecoveryCode(bool value) => setState(() {
        _useRecoveryCode = value;
        _responseCodeController.clear();
        _errorMessage = null;
      });

  Future<void> _submitNewPassword() async {
    final newPassword = _newPasswordController.text;
    final confirmPassword = _confirmPasswordController.text;

    setState(() => _errorMessage = null);

    if (newPassword.length < 8) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.authPasswordTooShort);
      return;
    }
    if (newPassword.toLowerCase() == _verifiedUsername?.toLowerCase()) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.authPasswordSameAsUsername);
      return;
    }
    if (newPassword != confirmPassword) {
      setState(() => _errorMessage = AppLocalizations.of(context)!.authPasswordsDoNotMatch);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref.read(authRepositoryProvider).updatePassword(_verifiedUserId!, newPassword);
      await ref.read(authRepositoryProvider).markPasswordChanged(_verifiedUserId!);

      // The recovery code is used up: show the user a new one (Part 2).
      if (_verifiedByRecoveryCode) {
        final user = await ref.read(authRepositoryProvider).getUserById(_verifiedUserId!);
        if (!mounted) return;
        if (user != null) await showRecoveryCode(context, user);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.forgotPasswordResetDone),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = AppLocalizations.of(context)!.forgotPasswordResetFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    // Same phone/tablet fix as login_screen.dart: fill the width (minus
    // side padding) on phones instead of the old `width * 0.3`, which
    // shrank to an unusably narrow card on tablet/phone widths.
    final isPhone = screenWidth < 600;
    final cardWidth = isPhone ? screenWidth - 48 : 460.0;
    final cardPadding = isPhone ? 20.0 : 32.0;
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
                    Icon(
                      Icons.password_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.forgotPasswordTitle,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),

                if (_verifiedUserId == null) ...[
                  AppSpacing.hMedium,
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment(
                          value: true,
                          icon: const Icon(Icons.key_outlined),
                          label: Text(l10n.forgotPasswordRecoveryTab)),
                      ButtonSegment(
                          value: false,
                          icon: const Icon(Icons.support_agent),
                          label: Text(l10n.forgotPasswordSupportTab)),
                    ],
                    selected: {_useRecoveryCode},
                    onSelectionChanged: _codeJustVerified
                        ? null
                        : (v) => _setUseRecoveryCode(v.first),
                  ),
                  AppSpacing.hMedium,

                  if (_useRecoveryCode)
                    Text(
                      l10n.forgotPasswordRecoveryIntro,
                      style: const TextStyle(fontSize: 13),
                    )
                  else ...[
                  Text(
                    l10n.authShareInstallationId,
                    style: const TextStyle(fontSize: 13),
                  ),

                  AppSpacing.hMedium,

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _installationId ?? l10n.authLoading,
                            style: const TextStyle(
                                fontFamily: 'monospace', fontSize: 17, fontWeight: FontWeight.w600),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.copy, size: 18),
                          tooltip: l10n.authCopyInstallationIdTooltip,
                          onPressed: _installationId == null ? null : _copyInstallationId,
                        ),
                      ],
                    ),
                  ),
                  ],

                  AppSpacing.hXlarge,

                  if (_codeJustVerified)
                    _buildSuccessBox(
                      l10n.forgotPasswordVerified,
                    )
                  else ...[
                    if (_companyName != null && _companyName!.isNotEmpty) ...[
                      Text(
                        l10n.forgotPasswordResettingFor(_companyName!),
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurfaceVariant),
                      ),
                      AppSpacing.hSmall,
                    ],
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        labelText: l10n.authUsernameLabel,
                        prefixIcon: const Icon(Icons.person),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    AppSpacing.hMedium,
                    TextField(
                      controller: _responseCodeController,
                      onSubmitted: (_) => _useRecoveryCode ? _verifyRecoveryCode() : _verifyCode(),
                      decoration: InputDecoration(
                        labelText: _useRecoveryCode ? l10n.authRecoveryCodeLabel : l10n.authResponseCodeLabel,
                        hintText: _useRecoveryCode ? 'XXXX-XXXX-XXXX-XXXX' : null,
                        prefixIcon: const Icon(Icons.vpn_key_outlined),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    if (_useRecoveryCode && _lockedFor != null) ...[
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
                        onPressed: _isVerifying ||
                                (_useRecoveryCode && (_lockedFor != null || _lockout == null))
                            ? null
                            : (_useRecoveryCode ? _verifyRecoveryCode : _verifyCode),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                        ),
                        child: _isVerifying
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(l10n.forgotPasswordVerify),
                      ),
                    ),
                  ],
                ] else ...[
                  _buildSuccessBox(
                    l10n.forgotPasswordVerified,
                  ),
                  AppSpacing.hMedium,
                  TextField(
                    controller: _newPasswordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: l10n.authNewPasswordMinLabel,
                      prefixIcon: const Icon(Icons.lock),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined),
                        onPressed: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                  ),
                  AppSpacing.hMedium,
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: l10n.authConfirmNewPasswordLabel,
                      prefixIcon: const Icon(Icons.lock),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    AppSpacing.hMedium,
                    _buildErrorBox(_errorMessage!),
                  ],
                  AppSpacing.hXlarge,
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submitNewPassword,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(l10n.forgotPasswordSetNew),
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
            child: Text(
              message,
              style: const TextStyle(color: Colors.green, fontSize: 13),
            ),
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
            child: Text(
              message,
              style: const TextStyle(color: Colors.red, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
