import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../providers/voting_provider.dart';

class PassReasonSheet extends ConsumerStatefulWidget {
  const PassReasonSheet({super.key});

  @override
  ConsumerState<PassReasonSheet> createState() => _PassReasonSheetState();
}

class _PassReasonSheetState extends ConsumerState<PassReasonSheet> {
  String? _selectedReason;

  final List<Map<String, String>> _reasons = [
    {'key': 'reason_expensive', 'id': 'expensive'},
    {'key': 'reason_fit', 'id': 'bad_fit'},
    {'key': 'reason_print', 'id': 'colorway_print'},
    {'key': 'reason_style', 'id': 'not_my_style'},
  ];

  void _submit() {
    if (_selectedReason == null) return;
    final loc = ref.read(localeProvider.notifier);
    ref.read(votingProvider.notifier).submitPassFeedback(_selectedReason!);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(loc.translate('pass_feedback_success')),
        backgroundColor: AppColors.cyberLime,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag Indicator
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textMuted.withOpacity(0.5),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Title & Subtitle
          Text(
            loc.translate('pass_feedback_title'),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            loc.translate('pass_feedback_subtitle'),
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),

          // Reason Options Grid
          Column(
            children: _reasons.map((r) {
              final isSelected = _selectedReason == r['id'];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => setState(() => _selectedReason = r['id']),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.coralRed.withOpacity(0.15)
                          : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.coralRed
                            : AppColors.surfaceGlassBorder,
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          loc.translate(r['key']!),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? AppColors.coralRed
                                : AppColors.textPrimary,
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle_rounded,
                              size: 20, color: AppColors.coralRed),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),

          // Submit CTA
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedReason != null ? _submit : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.cyberLime,
                foregroundColor: AppColors.textInverse,
                padding: const EdgeInsets.symmetric(vertical: 16),
                disabledBackgroundColor:
                    AppColors.surfaceGlassBorder.withOpacity(0.3),
              ),
              child: Text(
                loc.translate('submit_feedback'),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

