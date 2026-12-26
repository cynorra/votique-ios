import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/services/admob_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/localization/localization_service.dart';
import '../../../core/services/notification_service.dart';
import '../../auth/presentation/auth_hub_screen.dart';
import '../../auth/providers/auth_provider.dart';
import '../../voting/providers/voting_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _showTermsDialog(BuildContext context, LocaleNotifier loc) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          loc.translate('dialog_privacy_title'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Text(
            loc.translate('dialog_privacy_desc'),
            style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(loc.translate('dialog_ok'),
                style: const TextStyle(color: AppColors.cyberLime)),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(
      BuildContext screen, WidgetRef ref, LocaleNotifier loc) {
    showDialog(
      context: screen,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.coralRed, width: 1.5),
        ),
        title: Text(
          loc.translate('dialog_delete_account_title'),
          style: const TextStyle(
            color: AppColors.coralRed,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          loc.translate('dialog_delete_account_desc'),
          style: const TextStyle(color: AppColors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(loc.translate('dialog_cancel')),
          ),
          ElevatedButton(
            onPressed: () async {
              final navigator = Navigator.of(screen);
              final messenger = ScaffoldMessenger.of(screen);
              Navigator.pop(context);
              try {
                await ref
                    .read(accountServiceProvider)
                    .deleteAccount(ref.read(designRepositoryProvider));
                await ref.read(authProvider.notifier).clearLocalData();
                navigator.pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const AuthHubScreen()),
                  (route) => false,
                );
              } catch (e) {
                debugPrint('Account deletion failed: $e');
                messenger.showSnackBar(
                    SnackBar(content: Text(loc.translate('action_failed'))));
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coralRed,
              foregroundColor: Colors.white,
            ),
            child: Text(loc.translate('dialog_delete_account_confirm')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLang = ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final user = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          loc.translate('settings'),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          // Language Switch Tile
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceGlassBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.language_rounded,
                        color: AppColors.cyberLime),
                    const SizedBox(width: 14),
                    Text(
                      loc.translate('language'),
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                DropdownButton<AppLanguage>(
                  value: currentLang,
                  dropdownColor: AppColors.surfaceElevated,
                  underline: const SizedBox(),
                  icon: const Icon(Icons.arrow_drop_down,
                      color: AppColors.cyberLime),
                  items: [
                    DropdownMenuItem(
                      value: AppLanguage.en,
                      child: Text(loc.translate('language_en'),
                          style: const TextStyle(color: Colors.white)),
                    ),
                    DropdownMenuItem(
                      value: AppLanguage.tr,
                      child: Text(loc.translate('language_tr'),
                          style: const TextStyle(color: Colors.white)),
                    ),
                  ],
                  onChanged: (lang) {
                    if (lang != null) loc.setLanguage(lang);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Style & Fit Setup Revisit
          const SizedBox(height: 14),

          // Notification Toggle
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceGlassBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(Icons.notifications_active_outlined,
                          color: AppColors.electricViolet),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              loc.translate('notifications'),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              loc.translate('settings_notif_desc'),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: user.notificationsEnabled,
                  activeColor: AppColors.cyberLime,
                  onChanged: (val) async {
                    if (val) {
                      await NotificationService.instance.requestPermissions();
                    }
                    ref.read(authProvider.notifier).toggleNotifications();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Privacy & Terms
          _buildSettingsTile(
            icon: Icons.shield_outlined,
            title: loc.translate('terms_privacy'),
            subtitle: loc.translate('settings_terms_desc'),
            onTap: () => _showTermsDialog(context, loc),
          ),
          const SizedBox(height: 14),
          _buildSettingsTile(
            icon: Icons.open_in_new_rounded,
            title: loc.translate('privacy_policy'),
            onTap: () => launchUrl(Uri.parse('https://cynorra.github.io/votique/privacy-policy.html'),
                mode: LaunchMode.externalApplication),
          ),
          const SizedBox(height: 14),
          _buildSettingsTile(
            icon: Icons.mail_outline_rounded,
            title: loc.translate('contact_support'),
            onTap: () => launchUrl(Uri(scheme: 'mailto', path: 'eren.gp54@gmail.com', query: 'subject=Votique')),
          ),
          if (AdMobService.privacyOptionsRequired) ...[
            const SizedBox(height: 14),
            _buildSettingsTile(
              icon: Icons.tune_rounded,
              title: loc.translate('ad_privacy'),
              onTap: () => ConsentForm.showPrivacyOptionsForm((_) {}),
            ),
          ],
          const SizedBox(height: 28),

          // Danger Zone: Log out & Delete
          _buildSettingsTile(
            icon: Icons.logout_rounded,
            title: loc.translate('logout'),
            iconColor: AppColors.coralRed,
            titleColor: AppColors.coralRed,
            onTap: () async {
              final navigator = Navigator.of(context);
              await ref.read(accountServiceProvider).signOut();
              navigator.pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const AuthHubScreen()),
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 12),

          _buildSettingsTile(
            icon: Icons.delete_forever_rounded,
            title: loc.translate('delete_account'),
            iconColor: AppColors.textMuted,
            titleColor: AppColors.textMuted,
            onTap: () => _showDeleteAccountDialog(context, ref, loc),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color iconColor = AppColors.cyberLime,
    Color titleColor = AppColors.textPrimary,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.surfaceGlassBorder),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: titleColor,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
