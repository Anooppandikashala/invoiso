import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:invoiso/backup/auto_backup.dart';
import 'package:invoiso/backup/backup_manager.dart';
import 'package:invoiso/common/common.dart';
import 'package:invoiso/database/company_registry_service.dart';
import 'package:invoiso/l10n/app_localizations.dart';
import 'package:invoiso/models/backup_info.dart';
import 'package:invoiso/widgets/restart_required_dialog.dart';

class BackupManagementScreen extends StatefulWidget {
  const BackupManagementScreen({super.key});

  @override
  State<BackupManagementScreen> createState() => _BackupManagementScreenState();
}

class _BackupManagementScreenState extends State<BackupManagementScreen> {
  final BackupManager _backupManager = BackupManager();
  List<BackupInfo> _backups = [];
  bool _isLoading = false;
  AutoBackupSchedule _schedule = const AutoBackupSchedule();

  @override
  void initState() {
    super.initState();
    _loadBackups();
  }

  Future<void> _loadBackups() async {
    setState(() => _isLoading = true);

    try {
      final companyId =
          await CompanyRegistryService.getActiveCompanyId() ?? defaultCompanyId;
      final backups = await _backupManager.getBackupList(companyId);
      final schedule = await AutoBackup.schedule();
      if (mounted) {
        setState(() {
          _backups = backups;
          _schedule = schedule;
        });
      }
    } catch (e) {
      if (!mounted) return;
      _showErrorDialog(AppLocalizations.of(context)!.backupLoadErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _createBackup(BackupType type) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);

    try {
      final companyId =
          await CompanyRegistryService.getActiveCompanyId() ?? defaultCompanyId;
      final companyName = await CompanyRegistryService.getActiveCompanyName();
      final result = await _backupManager.createBackup(
        companyId: companyId,
        companyName: companyName,
        type: type,
      );

      if (result.success) {
        _showSuccessDialog(l10n.backupCreatedSuccessMessage);
        _loadBackups();
      } else {
        _showErrorDialog(result.message);
      }
    } catch (e) {
      _showErrorDialog(l10n.backupCreateErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _restoreBackup(BackupInfo backup) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _showConfirmDialog(
      l10n.backupRestoreConfirmTitle,
      l10n.backupRestoreConfirmBody,
    );

    if (!confirmed) return;

    setState(() => _isLoading = true);

    try {
      final result = await _blockWhile(_backupManager.restoreBackup(
        backupPath: backup.filePath,
      ));

      if (result.success) {
        _showRestartDialog();
      } else {
        _showErrorDialog(result.message);
      }
    } catch (e) {
      _showErrorDialog(l10n.backupRestoreErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _deleteBackup(BackupInfo backup) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _showConfirmDialog(
      l10n.backupDeleteConfirmTitle,
      l10n.backupDeleteConfirmBody,
    );

    if (!confirmed) return;

    setState(() => _isLoading = true);

    try {
      final success = await _backupManager.deleteBackup(backup.filePath);

      if (success) {
        _showSuccessDialog(l10n.backupDeletedSuccessMessage);
        _loadBackups();
      } else {
        _showErrorDialog(l10n.backupDeleteFailedMessage);
      }
    } catch (e) {
      _showErrorDialog(l10n.backupDeleteErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _downloadBackup(BackupInfo backup) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);
    try {
      final result = await _backupManager.downloadBackup(backup.filePath);
      if (result.success) {
        _showSuccessDialog(l10n.backupSavedToDownloadsMessage);
      } else {
        _showErrorDialog(result.message);
      }
    } catch (e) {
      _showErrorDialog(l10n.backupDownloadErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _shareBackup(BackupInfo backup) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _backupManager.shareBackup(backup.filePath);
    } catch (e) {
      _showErrorDialog(l10n.backupShareErrorMessage(e.toString()));
    }
  }

  Future<void> _importBackup() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isLoading = true);

    try {
      final result = await _blockWhile(_backupManager.importBackup());

      if (result.success) {
        _showRestartDialog();
      } else {
        _showErrorDialog(result.message);
      }
    } catch (e) {
      _showErrorDialog(l10n.backupImportErrorMessage(e.toString()));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.backupManagementTitle),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor ??
            Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actionsPadding: EdgeInsets.only(right: 50),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadBackups,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Action buttons
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 16),
                      child: Row(
                        spacing: 16,
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  _createBackup(BackupType.database),
                              icon: const Icon(Icons.backup),
                              label: Text(l10n.backupCreateDbButton),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => _createBackup(BackupType.json),
                              icon: const Icon(Icons.download),
                              label: Text(l10n.backupExportJsonButton),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _importBackup,
                              icon: const Icon(Icons.upload),
                              label: Text(l10n.backupImportButton),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 8),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline,
                              size: 16,
                              color: Theme.of(context).colorScheme.onSurfaceVariant),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l10n.backupPhotosNote,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context).colorScheme.onSurfaceVariant),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                _buildAutoBackupCard(),

                const Divider(),

                // Backup list
                Expanded(
                  child: _backups.isEmpty
                      ? Center(
                          child: Text(
                            l10n.backupNoBackupsFoundMessage,
                            style: const TextStyle(fontSize: 16),
                          ),
                        )
                      : Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 900),
                            child: ListView.builder(
                              itemCount: _backups.length,
                              itemBuilder: (context, index) {
                                final backup = _backups[index];
                                return _buildBackupTile(backup);
                              },
                            ),
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  Future<void> _setSchedule(AutoBackupSchedule schedule) async {
    setState(() => _schedule = schedule);
    try {
      await AutoBackup.saveSchedule(schedule);
    } catch (e) {
      _showErrorDialog(e.toString());
    }
  }

  // Automatic backups: how often, then the day and time that fit it.
  Widget _buildAutoBackupCard() {
    final l10n = AppLocalizations.of(context)!;
    final muted = TextStyle(
        fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant);
    final last = _backupManager.lastAutoBackup(_backups);
    final error = AutoBackup.lastError;
    final s = _schedule;
    final time = TimeOfDay(hour: s.hour, minute: s.minute);
    final lang = Localizations.localeOf(context).languageCode;
    final weekday =
        DateFormat.EEEE(DateFormat.localeExists(lang) ? lang : 'en');
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Card(
          margin: const EdgeInsets.fromLTRB(32, 4, 32, 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Icon(Icons.schedule),
                    Text(l10n.backupAutoTitle,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    DropdownButton<AutoBackupEvery>(
                      value: s.every,
                      items: [
                        for (final (every, label) in [
                          (AutoBackupEvery.off, l10n.backupAutoOff),
                          (AutoBackupEvery.hourly, l10n.backupAutoHourly),
                          (AutoBackupEvery.daily, l10n.backupAutoDaily),
                          (AutoBackupEvery.weekly, l10n.backupAutoWeekly),
                          (AutoBackupEvery.monthly, l10n.backupAutoMonthly),
                        ])
                          DropdownMenuItem(value: every, child: Text(label)),
                      ],
                      onChanged: (v) => _setSchedule(s.copyWith(every: v)),
                    ),
                    if (s.every == AutoBackupEvery.weekly)
                      DropdownButton<int>(
                        value: s.weekday,
                        items: [
                          for (var d = 1; d <= 7; d++)
                            // 1 January 2024 was a Monday.
                            DropdownMenuItem(
                                value: d,
                                child: Text(weekday.format(DateTime(2024, 1, d)))),
                        ],
                        onChanged: (v) => _setSchedule(s.copyWith(weekday: v)),
                      ),
                    if (s.every == AutoBackupEvery.monthly)
                      DropdownButton<int>(
                        value: s.monthDay,
                        items: [
                          for (var d = 1; d <= 31; d++)
                            DropdownMenuItem(
                                value: d, child: Text(l10n.backupAutoDayOfMonth(d))),
                        ],
                        onChanged: (v) => _setSchedule(s.copyWith(monthDay: v)),
                      ),
                    if (s.every != AutoBackupEvery.off &&
                        s.every != AutoBackupEvery.hourly)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.access_time, size: 18),
                        label: Text(time.format(context)),
                        onPressed: () async {
                          final picked = await showTimePicker(
                              context: context, initialTime: time);
                          if (picked == null || !mounted) return;
                          _setSchedule(s.copyWith(
                              hour: picked.hour, minute: picked.minute));
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(l10n.backupAutoNote, style: muted),
                const SizedBox(height: 4),
                error != null
                    ? Text(l10n.backupAutoFailedMessage(error),
                        style: muted.copyWith(
                            color: Theme.of(context).colorScheme.error))
                    : Text(
                        last == null
                            ? l10n.backupAutoNoneYet
                            : l10n.backupAutoLast(
                                DateFormat('MMM dd, yyyy HH:mm').format(last)),
                        style: muted),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackupTile(BackupInfo backup) {
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat('MMM dd, yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              backup.type == BackupType.database ? Colors.blue : Colors.green,
          child: Icon(
            backup.type == BackupType.database ? Icons.storage : Icons.code,
            color: Colors.white,
          ),
        ),
        title: Text(backup.fileName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.backupSizeLabel(backup.formattedSize)),
            Text(l10n.backupCreatedLabel(dateFormat.format(backup.createdAt))),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            switch (value) {
              case 'restore':
                _restoreBackup(backup);
                break;
              case 'download':
                _downloadBackup(backup);
                break;
              case 'share':
                _shareBackup(backup);
                break;
              case 'delete':
                _deleteBackup(backup);
                break;
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'restore',
              child: ListTile(
                leading: const Icon(Icons.restore),
                title: Text(l10n.actionRestore),
              ),
            ),
            PopupMenuItem(
              value: 'download',
              child: ListTile(
                leading: const Icon(Icons.download),
                title: Text(l10n.createInvoiceDownloadLabel),
              ),
            ),
            PopupMenuItem(
              value: 'share',
              child: ListTile(
                leading: const Icon(Icons.share),
                title: Text(l10n.actionShare),
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: ListTile(
                leading: const Icon(Icons.delete),
                title: Text(l10n.actionDelete),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> _showConfirmDialog(String title, String message) async {
    final l10n = AppLocalizations.of(context)!;
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(l10n.actionCancel),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l10n.actionConfirm),
              ),
            ],
          ),
        ) ??
        false;
  }

  // Restore / import: nothing else can be opened until it ends, so the
  // restart message is always seen and nobody works on data being replaced.
  Future<T> _blockWhile<T>(Future<T> work) async {
    final navigator = Navigator.of(context, rootNavigator: true);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: CircularProgressIndicator()),
      ),
    );
    try {
      return await work;
    } finally {
      navigator.pop();
    }
  }

  void _showRestartDialog() {
    final l10n = AppLocalizations.of(context)!;
    showRestartRequiredDialog(context,
        title: l10n.backupRestoreSuccessTitle,
        body: l10n.backupRestoreSuccessBody);
  }

  void _showSuccessDialog(String message) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.commonSuccessTitle),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.actionOk),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.commonErrorTitle),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.actionOk),
          ),
        ],
      ),
    );
  }
}
