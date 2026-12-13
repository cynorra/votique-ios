import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/models/clothing_item.dart';
import '../../../core/services/admob_service.dart';
import '../../../core/widgets/design_photo.dart';
import '../../voting/providers/voting_provider.dart';
import 'product_insight_detail_screen.dart';

final approvedDesignsProvider = FutureProvider.autoDispose<List<ClothingItem>>(
    (ref) => ref.read(designRepositoryProvider).approved());

/// The community's designs, the most wanted first.
class ExploreFeedScreen extends ConsumerWidget {
  const ExploreFeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final designs = ref.watch(approvedDesignsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => ref.refresh(approvedDesignsProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              Text(loc.translate('explore'),
                  style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              Text(loc.translate('top_voted'),
                  style: const TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 16),
              const Center(child: AdBannerWidget()),
              const SizedBox(height: 16),
              ...designs.when(
                loading: () => [
                  const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.cyberLime)),
                ],
                error: (_, _) => [Text(loc.translate('action_failed'))],
                data: (items) {
                  final ranked = [...items]
                    ..sort((a, b) => b.buyVotes.compareTo(a.buyVotes));
                  if (ranked.isEmpty) {
                    return [Text(loc.translate('no_designs_yet'))];
                  }
                  return [
                    for (final item in ranked) _tile(context, item, loc),
                  ];
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, ClothingItem item, LocaleNotifier loc) =>
      Card(
        color: AppColors.surfaceElevated,
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          contentPadding: const EdgeInsets.all(10),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: DesignPhoto(item.image, width: 64, height: 64),
          ),
          title: Text(item.title,
              maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(
              '${item.authorName} · ${item.totalVotes} ${loc.translate('votes')}'),
          trailing: Text('${item.approvalRate.round()}%',
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: AppColors.acidGreen)),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => ProductInsightDetailScreen(item: item)),
          ),
        ),
      );
}
