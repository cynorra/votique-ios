import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF0C0E12);
  static const Color surface = Color(0xFF14171F);
  static const Color surfaceElevated = Color(0xFF1A1E29);
  static const Color surfaceGlass = Color(0x331C212E);
  static const Color surfaceGlassBorder = Color(0x22FFFFFF);

  // Brand Accents
  static const Color cyberLime = Color(0xFFD4FF00); // Main punchy neon
  static const Color acidGreen = Color(0xFF00E599); // Buy / Success green
  static const Color electricViolet = Color(0xFF8B5CF6); // Premium / Viral accent
  static const Color coralRed = Color(0xFFFF3366); // Pass / Reject red
  static const Color iceBlue = Color(0xFF38BDF8); // Info / Tech accent
  static const Color gold = Color(0xFFFFB800); // Gold Trendsetter badge

  // Text Colors
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
  static const Color textInverse = Color(0xFF090A0F);

  // Gradients
  static const LinearGradient cyberGradient = LinearGradient(
    colors: [Color(0xFFD4FF00), Color(0xFF00E599)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient violetGradient = LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFFD946EF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardDarkGradient = LinearGradient(
    colors: [Color(0xFF161A24), Color(0xFF0E1118)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient glassOverlayGradient = LinearGradient(
    colors: [Colors.transparent, Color(0xCC0C0E12), Color(0xF20C0E12)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

