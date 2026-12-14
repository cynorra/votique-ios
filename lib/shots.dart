import 'dart:io' show Directory, File;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_strings.dart';
import 'core/localization/localization_service.dart';
import 'features/auth/presentation/onboarding_screen.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/navigation/main_navigation_shell.dart';

/// Store screenshot mode: only in simulator builds made with SHOTS=true.
const screenshotMode = bool.fromEnvironment('SHOTS');

/// Dart cannot read environment variables on iOS, so the workflow writes the
/// screen and the language to a file in the app's temporary folder.
String _setting(int line) {
  if (!screenshotMode) return '';
  try {
    final lines = File('${Directory.systemTemp.path}/shot').readAsLinesSync();
    return line < lines.length ? lines[line].trim() : '';
  } catch (_) {
    return '';
  }
}

/// Opens the requested screen, as a guest, in the requested language.
class ShotHost extends ConsumerStatefulWidget {
  const ShotHost({super.key});

  @override
  ConsumerState<ShotHost> createState() => _ShotHostState();
}

class _ShotHostState extends ConsumerState<ShotHost> {
  late final Future<void> _ready = _prepare();
  final String _shot = _setting(0);

  Future<void> _prepare() async {
    final locale = ref.read(localeProvider.notifier);
    // Let the saved language load first, then override it.
    await Future<void>.delayed(const Duration(seconds: 1));
    await locale.setLanguage(
        _setting(1) == 'tr' ? AppLanguage.tr : AppLanguage.en);
    if (_shot != 'welcome') await ref.read(accountServiceProvider).signInAsGuest();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<void>(
        future: _ready,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const SizedBox.shrink();
          if (_shot == 'welcome') return const OnboardingScreen();
          final tab = const {'explore': 1, 'create': 2, 'profile': 3}[_shot] ?? 0;
          return MainNavigationShell(initialTab: tab);
        },
      );
}
