import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';

class ForceUpdateScreen extends ConsumerWidget {
  final bool isMaintenance;

  const ForceUpdateScreen({super.key, this.isMaintenance = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loc = ref.read(localeProvider.notifier);
    ref.watch(localeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon Box
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: isMaintenance
                        ? AppColors.gold
                        : AppColors.coralRed,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isMaintenance ? AppColors.gold : AppColors.coralRed)
                          .withOpacity(0.2),
                      blurRadius: 28,
                    ),
                  ],
                ),
                child: Icon(
                  isMaintenance
                      ? Icons.build_circle_rounded
                      : Icons.system_update_rounded,
                  size: 50,
                  color:
                      isMaintenance ? AppColors.gold : AppColors.coralRed,
                ),
              ),
              const SizedBox(height: 32),

              // Title
              Text(
                loc.translate(isMaintenance ? 'maintenance_title' : 'update_title'),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                loc.translate(isMaintenance ? 'maintenance_desc' : 'update_desc'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              // Update Action
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(loc.translate('redirecting_store')),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cyberLime,
                    foregroundColor: AppColors.textInverse,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    loc.translate('update_now'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
