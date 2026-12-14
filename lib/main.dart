import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/services/admob_service.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/splash_screen.dart';
import 'firebase_options.dart';
import 'shots.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize system local notifications
  await NotificationService.instance.initialize();

  // Initialize AdMob Mobile Ads
  if (!screenshotMode) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await NotificationService.instance.requestPermissions();
      await AdMobService.instance.initialize();
    });
  }

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0C0E12),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Lock to portrait mode for optimal voting deck swipe ergonomics
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(
    const ProviderScope(
      child: CynorraApp(),
    ),
  );
}

class CynorraApp extends StatelessWidget {
  const CynorraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Votique',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: screenshotMode ? const ShotHost() : const SplashScreen(),
    );
  }
}

// Backward-compatible alias for existing tests
typedef VotiqueApp = CynorraApp;
