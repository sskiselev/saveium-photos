import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:immich_mobile/extensions/build_context_extensions.dart';
import 'package:immich_mobile/generated/translations.g.dart';
import 'package:immich_mobile/providers/backup/backup.provider.dart';
import 'package:immich_mobile/providers/infrastructure/settings.provider.dart';
import 'package:immich_mobile/widgets/common/saveium_nav_icon.dart';

class BackupToggleButton extends ConsumerStatefulWidget {
  final VoidCallback onStart;
  final VoidCallback onStop;

  const BackupToggleButton({super.key, required this.onStart, required this.onStop});

  @override
  ConsumerState<BackupToggleButton> createState() => BackupToggleButtonState();
}

class BackupToggleButtonState extends ConsumerState<BackupToggleButton> {
  bool _isEnabled = false;

  @override
  void initState() {
    super.initState();
    _isEnabled = ref.read(appConfigProvider).backup.enabled;
  }

  Future<void> _onToggle(bool value) async {
    await ref.read(settingsProvider).write(.backupEnabled, value);

    setState(() {
      _isEnabled = value;
    });

    if (value) {
      widget.onStart.call();
    } else {
      widget.onStop.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final uploadTasks = ref.watch(backupProvider.select((state) => state.uploadItems));

    final isSyncing = ref.watch(backupProvider.select((state) => state.isSyncing));

    final iCloudProgress = ref.watch(backupProvider.select((state) => state.iCloudDownloadProgress));

    final errorCount = ref.watch(backupProvider.select((state) => state.errorCount));

    final isProcessing = uploadTasks.isNotEmpty || isSyncing || iCloudProgress.isNotEmpty;

    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLow,
        border: Border.all(color: context.colorScheme.outline),
        borderRadius: const BorderRadius.all(Radius.circular(4)),
      ),
      child: Row(
        children: [
          if (isProcessing)
            const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2))
          else
            SaveiumNavIcon('upload-cloud', color: context.primaryColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.t.enable_backup,
                  style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                if (errorCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      context.t.upload_error_with_count(count: errorCount),
                      style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.error),
                    ),
                  ),
              ],
            ),
          ),
          Switch.adaptive(value: _isEnabled, onChanged: (value) => _onToggle(value)),
        ],
      ),
    );
  }
}
