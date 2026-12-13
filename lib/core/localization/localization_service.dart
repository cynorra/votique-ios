import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_strings.dart';

final localeProvider =
    NotifierProvider<LocaleNotifier, AppLanguage>(LocaleNotifier.new);

class LocaleNotifier extends Notifier<AppLanguage> {
  static const String _prefKey = 'app_language';

  @override
  AppLanguage build() {
    _loadSavedLanguage();
    return AppLanguage.en;
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString(_prefKey);
      if (savedCode == 'tr') {
        state = AppLanguage.tr;
      } else {
        state = AppLanguage.en;
      }
    } catch (_) {
      state = AppLanguage.en;
    }
  }

  Future<void> toggleLanguage() async {
    final next = state == AppLanguage.en ? AppLanguage.tr : AppLanguage.en;
    await setLanguage(next);
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, language == AppLanguage.tr ? 'tr' : 'en');
    } catch (_) {}
  }

  String formatPrice(double usdPrice) {
    if (state == AppLanguage.tr) {
      final tryPrice = (usdPrice * 34).round();
      return '₺$tryPrice';
    } else {
      return '\$${usdPrice.toStringAsFixed(2)}';
    }
  }

  String translate(String key) {
    return AppStrings.get(key, state);
  }
}
