import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/services/admob_service.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/voting_provider.dart';

class QuotaEmptyStateWidget extends ConsumerWidget {
  final bool isQuotaReached;

  const QuotaEmptyStateWidget({
    super.key,
    required this.isQuotaReached,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);

    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ambient icon box
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isQuotaReached
                        ? AppColors.cyberLime
                        : AppColors.electricViolet,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isQuotaReached
                              ? AppColors.cyberLime
                              : AppColors.electricViolet)
                          .withOpacity(0.2),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Icon(
                  isQuotaReached
                      ? Icons.military_tech_rounded
                      : Icons.checkroom_rounded,
                  size: 42,
                  color: isQuotaReached
                      ? AppColors.cyberLime
                      : AppColors.electricViolet,
                ),
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                loc.translate(
                    isQuotaReached ? 'quota_reached_title' : 'pool_empty_title'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 10),

              // Description
              Text(
                loc.translate(
                    isQuotaReached ? 'quota_reached_desc' : 'pool_empty_desc'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),

              // Actions
              if (isQuotaReached) ...[
                // Rewarded Ad Bonus Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final messenger = ScaffoldMessenger.of(context);
                      AdMobService.instance.showRewardedAd(
                        onAdFailedToLoad: () => messenger.showSnackBar(
                          SnackBar(content: Text(loc.translate('ad_not_ready'))),
                        ),
                        onEarnedReward: (amount) {
                          ref.read(authProvider.notifier).addPoints(25);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(loc.translate('ad_reward_success')),
                              backgroundColor: AppColors.cyberLime,
                            ),
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.card_giftcard_rounded, size: 20),
                    label: Text(
                      loc.translate('watch_ad_bonus'),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Free Influence Vote Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ref.read(votingProvider.notifier).load();
                    },
                    icon: const Icon(Icons.refresh_rounded, size: 20),
                    label: Text(loc.translate('vote_free_influence')),
                  ),
                ),
              ] else
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ref.read(votingProvider.notifier).load();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.electricViolet,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.refresh_rounded, size: 20),
                    label: Text(loc.translate('refresh_deck')),
                  ),
                ),

              const SizedBox(height: 20),

              // AdMob Banner Unit
              const AdBannerWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
