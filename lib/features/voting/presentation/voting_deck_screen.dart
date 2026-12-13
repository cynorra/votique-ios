import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../../auth/providers/auth_provider.dart';
import '../../explore/presentation/product_insight_detail_screen.dart';
import '../../sharing/share_design.dart';
import '../providers/voting_provider.dart';
import 'pass_reason_sheet.dart';
import 'quota_empty_state_screen.dart';
import 'widgets/attention_check_dialog.dart';
import 'report_sheet.dart';
import 'widgets/swipeable_clothing_card.dart';

class VotingDeckScreen extends ConsumerStatefulWidget {
  const VotingDeckScreen({super.key});

  @override
  ConsumerState<VotingDeckScreen> createState() => _VotingDeckScreenState();
}

class _VotingDeckScreenState extends ConsumerState<VotingDeckScreen> {
  final GlobalKey<SwipeableClothingCardState> _cardKey =
      GlobalKey<SwipeableClothingCardState>();

  final List<Map<String, String>> _categories = [
    {'id': 'all', 'labelKey': 'all'},
    {'id': 'tshirt', 'labelKey': 'tshirts'},
    {'id': 'hoodie', 'labelKey': 'hoodies'},
    {'id': 'sweatshirt', 'labelKey': 'sweatshirts'},
    {'id': 'jacket', 'labelKey': 'jackets'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(votingProvider.notifier).onCardRendered();
    });
  }

  void _openShareModal() {
    final item = ref.read(votingProvider).currentItem;
    if (item == null) return;
    shareDesign(item, ref.read(localeProvider.notifier));
  }

  void _openPassReasonModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const PassReasonSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final votingState = ref.watch(votingProvider);
    final user = ref.watch(authProvider);

    // Listen for anti-cheat attention check trigger
    ref.listen<VotingState>(votingProvider, (prev, next) {
      if (next.showAttentionCheck &&
          (prev == null || !prev.showAttentionCheck)) {
        if (next.attentionCheckAnswer != null) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => AttentionCheckDialog(
              correctAnswer: next.attentionCheckAnswer!,
            ),
          );
        }
      }
    });

    final currentItem = votingState.currentItem;
    final isQuotaReached = user.dailyVoteCount >= 50;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar: Live Points Counter & Daily Quota Ring
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // App Brand Minimalist
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(12),
                          border:
                              Border.all(color: AppColors.surfaceGlassBorder),
                        ),
                        child: const Icon(Icons.style_rounded,
                            size: 18, color: AppColors.cyberLime),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        loc.translate('app_name').toUpperCase(),
                        style: const TextStyle(
                          fontFamily: 'SpaceGrotesk',
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          letterSpacing: 1.5,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),

                  // Points & Quota Cluster
                  Row(
                    children: [
                      // Animated Points Pill
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppColors.cyberLime.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.bolt_rounded,
                                size: 16, color: AppColors.cyberLime),
                            const SizedBox(width: 4),
                            Text(
                              '${user.points}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 14,
                                color: AppColors.cyberLime,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              loc.translate('pts'),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),

                      // Daily Quota Progress Ring
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 36,
                            height: 36,
                            child: CircularProgressIndicator(
                              value: (user.dailyVoteCount / 50).clamp(0.0, 1.0),
                              strokeWidth: 3.5,
                              backgroundColor:
                                  AppColors.surfaceGlassBorder,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                user.dailyVoteCount >= 50
                                    ? AppColors.gold
                                    : AppColors.cyberLime,
                              ),
                            ),
                          ),
                          Text(
                            '${user.dailyVoteCount}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Category Filter Horizontal Scroll
            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected =
                      votingState.selectedCategory == cat['id'];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(loc.translate(cat['labelKey']!)),
                      selected: isSelected,
                      onSelected: (_) {
                        ref
                            .read(votingProvider.notifier)
                            .setCategory(cat['id']!);
                      },
                      selectedColor: AppColors.cyberLime,
                      backgroundColor: AppColors.surfaceElevated,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected
                            ? AppColors.textInverse
                            : AppColors.textSecondary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.cyberLime
                              : AppColors.surfaceGlassBorder,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // Card Deck Area
            Expanded(
              child: votingState.loading
                  ? const Center(
                      child: CircularProgressIndicator(color: AppColors.cyberLime))
                  : votingState.loadFailed
                      ? Center(
                          child: TextButton.icon(
                            onPressed: () =>
                                ref.read(votingProvider.notifier).load(),
                            icon: const Icon(Icons.refresh_rounded),
                            label: Text(loc.translate('retry')),
                          ),
                        )
                      : currentItem != null
                  ? SwipeableClothingCard(
                      key: _cardKey,
                      item: currentItem,
                                      buyLabel: loc.translate('buy'),
                      passLabel: loc.translate('pass'),
                      onSwiped: (isBuy) {
                        ref
                            .read(votingProvider.notifier)
                            .castVote(isBuy: isBuy);
                      },
                      onShareTap: _openShareModal,
                      onDetailsTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProductInsightDetailScreen(
                              item: currentItem,
                            ),
                          ),
                        );
                      },
                    )
                  : QuotaEmptyStateWidget(
                      isQuotaReached: isQuotaReached,
                    ),
            ),

            // Bottom Action Deck Panel
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Pass Button (Red)
                  _buildActionButton(
                    icon: Icons.close_rounded,
                    color: AppColors.coralRed,
                    size: 60,
                    iconSize: 28,
                    onTap: () {
                      _cardKey.currentState?.swipeCard(isBuy: false);
                    },
                    tooltip: loc.translate('pass'),
                  ),

                  // Report or block
                  _buildActionButton(
                    icon: Icons.flag_outlined,
                    color: AppColors.gold,
                    size: 48,
                    iconSize: 22,
                    isEnabled: currentItem != null,
                    onTap: () {
                      if (currentItem != null) {
                        showReportSheet(context, currentItem);
                      }
                    },
                    tooltip: loc.translate('report'),
                  ),

                  // Pass Reason Feedback Button
                  _buildActionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    color: AppColors.electricViolet,
                    size: 48,
                    iconSize: 22,
                    onTap: _openPassReasonModal,
                    tooltip: loc.translate('pass_feedback_title'),
                  ),

                  // Buy Button (Green)
                  _buildActionButton(
                    icon: Icons.favorite_rounded,
                    color: AppColors.acidGreen,
                    size: 60,
                    iconSize: 28,
                    onTap: () {
                      _cardKey.currentState?.swipeCard(isBuy: true);
                    },
                    tooltip: loc.translate('buy'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required double size,
    required double iconSize,
    required VoidCallback onTap,
    bool isEnabled = true,
    required String tooltip,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: isEnabled ? onTap : null,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: isEnabled ? 1.0 : 0.35,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceElevated,
              border: Border.all(
                color: color.withOpacity(0.4),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.15),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

