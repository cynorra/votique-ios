import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/models/clothing_item.dart';
import '../providers/voting_provider.dart';

/// Report a design or block its creator; either way it leaves the deck.
Future<void> showReportSheet(BuildContext context, ClothingItem item) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surfaceElevated,
    builder: (_) => _ReportSheet(item: item),
  );
}

class _ReportSheet extends ConsumerWidget {
  final ClothingItem item;
  const _ReportSheet({required this.item});

  Future<void> _run(BuildContext context, Future<void> Function() action,
      String done, String failed, VoidCallback onDone) async {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    try {
      await action();
      onDone();
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final repo = ref.read(designRepositoryProvider);
    final voting = ref.read(votingProvider.notifier);

    Widget report(String reason, String labelKey) => ListTile(
          leading: const Icon(Icons.flag_outlined, color: AppColors.coralRed),
          title: Text(loc.translate(labelKey)),
          onTap: () => _run(
            context,
            () => repo.report(item.id, reason),
            loc.translate('report_sent'),
            loc.translate('action_failed'),
            () => voting.removeWhere((i) => i.id == item.id),
          ),
        );

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          report('offensive', 'report_offensive'),
          report('stolen', 'report_stolen'),
          report('spam', 'report_spam'),
          ListTile(
            leading: const Icon(Icons.block, color: AppColors.gold),
            title: Text(loc.translate('block_creator')),
            onTap: () => _run(
              context,
              () => repo.block(item.authorUid),
              loc.translate('creator_blocked'),
              loc.translate('action_failed'),
              () => voting.removeWhere((i) => i.authorUid == item.authorUid),
            ),
          ),
        ],
      ),
    );
  }
}
