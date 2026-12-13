import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/localization_service.dart';
import '../../providers/voting_provider.dart';

class AttentionCheckDialog extends ConsumerWidget {
  final String correctAnswer;

  const AttentionCheckDialog({super.key, required this.correctAnswer});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);

    final List<String> options = [
      correctAnswer,
      'Golden Parachute',
      'Silent Umbrella',
      'Paper Lantern',
    ]..shuffle();

    return AlertDialog(
      backgroundColor: AppColors.surfaceElevated,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.cyberLime, width: 1.5),
      ),
      title: Row(
        children: [
          const Icon(Icons.shield_rounded, color: AppColors.cyberLime, size: 24),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              loc.translate('attention_check_title'),
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.translate('attention_check_desc'),
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          Column(
            children: options.map((opt) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      final isCorrect = opt == correctAnswer;
                      ref
                          .read(votingProvider.notifier)
                          .answerAttentionCheck(isCorrect);
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isCorrect
                              ? 'Verified! Your voting integrity is confirmed. ✅'
                              : 'Incorrect answer. Points paused for 24h due to anti-cheat policy. ⚠️'),
                          backgroundColor:
                              isCorrect ? AppColors.acidGreen : AppColors.coralRed,
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AppColors.surfaceGlassBorder),
                    ),
                    child: Text(
                      opt,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

