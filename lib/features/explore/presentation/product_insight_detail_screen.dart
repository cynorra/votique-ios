import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/models/clothing_item.dart';
import '../../../core/widgets/design_photo.dart';
import '../../sharing/share_design.dart';
import '../../voting/presentation/report_sheet.dart';

/// One design with its real vote numbers.
class ProductInsightDetailScreen extends ConsumerWidget {
  final ClothingItem item;
  const ProductInsightDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share_rounded),
            onPressed: () => shareDesign(item, loc),
          ),
          IconButton(
            icon: const Icon(Icons.flag_outlined),
            tooltip: loc.translate('report'),
            onPressed: () => showReportSheet(context, item),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(
                aspectRatio: 4 / 5, child: DesignPhoto(item.image)),
          ),
          const SizedBox(height: 18),
          Text(item.title,
              style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary)),
          const SizedBox(height: 4),
          Text(item.authorName,
              style: const TextStyle(color: AppColors.textSecondary)),
          if (item.description.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(item.description, style: const TextStyle(height: 1.5)),
          ],
          const SizedBox(height: 22),
          LinearProgressIndicator(
            value: item.approvalRate / 100,
            minHeight: 10,
            borderRadius: BorderRadius.circular(6),
            color: AppColors.acidGreen,
            backgroundColor: AppColors.coralRed.withValues(alpha: 0.35),
          ),
          const SizedBox(height: 8),
          Text(
              '${item.approvalRate.round()}% ${loc.translate('buy')} · ${item.totalVotes} ${loc.translate('votes')}'),
        ],
      ),
    );
  }
}
