import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/localization_service.dart';
import '../providers/auth_provider.dart';
import '../../navigation/main_navigation_shell.dart';

/// Apple, Google or guest. Guests can vote; submitting a design needs an account.
class AuthHubScreen extends ConsumerStatefulWidget {
  const AuthHubScreen({super.key});

  @override
  ConsumerState<AuthHubScreen> createState() => _AuthHubScreenState();
}

class _AuthHubScreenState extends ConsumerState<AuthHubScreen> {
  bool _busy = false;

  Future<void> _signIn(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    final failed = ref.read(localeProvider.notifier).translate('sign_in_failed');
    try {
      await action();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainNavigationShell()),
        (route) => false,
      );
    } catch (_) {
      // Also reached when the user closes the Apple or Google sheet.
      if (mounted) setState(() => _busy = false);
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(localeProvider);
    final loc = ref.read(localeProvider.notifier);
    final accounts = ref.read(accountServiceProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.checkroom_rounded,
                  size: 72, color: AppColors.cyberLime),
              const SizedBox(height: 20),
              const Text(
                'Votique',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: AppColors.textPrimary),
              ),
              const SizedBox(height: 10),
              Text(
                loc.translate('auth_tagline'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 14, color: AppColors.textSecondary, height: 1.5),
              ),
              const Spacer(),
              if (Platform.isIOS) ...[
                FilledButton.icon(
                  onPressed: _busy ? null : () => _signIn(accounts.signInWithApple),
                  icon: const Icon(Icons.apple, size: 24),
                  label: Text(loc.translate('continue_apple')),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    minimumSize: const Size.fromHeight(52),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              OutlinedButton.icon(
                onPressed: _busy ? null : () => _signIn(accounts.signInWithGoogle),
                icon: const Icon(Icons.g_mobiledata_rounded,
                    size: 28, color: Colors.white),
                label: Text(loc.translate('continue_google'),
                    style: const TextStyle(color: Colors.white)),
                style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52)),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: _busy ? null : () => _signIn(accounts.signInAsGuest),
                child: Text(loc.translate('browse_as_guest'),
                    style: const TextStyle(color: AppColors.cyberLime)),
              ),
              const SizedBox(height: 8),
              Text(
                loc.translate('auth_terms'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
