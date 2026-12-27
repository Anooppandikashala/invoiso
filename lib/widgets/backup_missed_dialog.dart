import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/backup/auto_backup.dart';
import 'package:invoiso/l10n/app_localizations.dart';

/// At login: when the last automatic backup was missed or failed, offers to
/// make it now. The backup runs on while the user works.
Future<void> maybeOfferMissedBackup(BuildContext context) async {
  final problem = await AutoBackup.problemAtLogin();
  if (problem == null || !context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final error = problem.error;
  final backUp = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.backup_outlined, size: 32),
      title: Text(error != null ? l10n.backupFailedTitle : l10n.backupMissedTitle),
      content: SizedBox(
        width: 420,
        child: Text('${error != null ? l10n.backupAutoFailedMessage(error) : l10n.backupMissedBody(DateFormat('MMM dd, yyyy HH:mm').format(problem.planned))}'
            '\n\n${l10n.backupNowQuestion}'),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.recoveryCodeLater)),
        FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.backupNowButton)),
      ],
    ),
  );
  if (backUp != true) return;
  AutoBackup.backUpNow().then((error) => messenger.showSnackBar(SnackBar(
      content: Text(error == null
          ? l10n.backupCreatedSuccessMessage
          : l10n.backupAutoFailedMessage(error)))));
}
