import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/backend/account_service.dart';
import '../../../core/models/user_profile.dart';
import '../../../core/services/notification_service.dart';

final accountServiceProvider = Provider<AccountService>((ref) => AccountService());

final authProvider =
    NotifierProvider<AuthNotifier, UserProfile>(AuthNotifier.new);

/// The Firebase account plus the points and preferences kept on the device.
class AuthNotifier extends Notifier<UserProfile> {
  static const _points = 'user_points';
  static const _votes = 'user_votes';
  static const _daily = 'user_daily_votes';
  static const _day = 'user_daily_day';
  static const _since = 'user_since';

  @override
  UserProfile build() {
    final accounts = ref.read(accountServiceProvider);
    final sub = accounts.changes.listen((user) => _apply(user));
    ref.onDispose(sub.cancel);
    Future.microtask(_loadFromStorage);
    return _profileOf(accounts.user, UserProfile.empty());
  }

  UserProfile _profileOf(User? user, UserProfile base) {
    final email = user?.email ?? '';
    final name = user?.displayName?.trim() ?? '';
    final fallback = email.isEmpty ? 'guest' : email.split('@').first;
    return base.copyWith(
      id: user?.uid ?? '',
      email: email,
      username: name.isEmpty ? fallback : name,
      isGuest: user?.isAnonymous ?? true,
    );
  }

  void _apply(User? user) => state = _profileOf(user, state);

  static String _today() => DateTime.now().toIso8601String().substring(0, 10);

  Future<void> _loadFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final since = prefs.getInt(_since) ?? DateTime.now().millisecondsSinceEpoch;
      await prefs.setInt(_since, since);
      state = state.copyWith(
        points: prefs.getInt(_points) ?? 0,
        totalVotes: prefs.getInt(_votes) ?? 0,
        dailyVoteCount: prefs.getString(_day) == _today() ? prefs.getInt(_daily) ?? 0 : 0,
        memberSince: DateTime.fromMillisecondsSinceEpoch(since),
      );
    } catch (_) {}
  }

  Future<void> addPoints(int amount) async {
    final oldTier = state.tier;
    final updated = state.points + amount;
    state = state.copyWith(points: updated);
    if (state.tier != oldTier && state.notificationsEnabled) {
      NotificationService.instance.showTierLevelUpNotification(newTier: state.tier);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_points, updated);
  }

  Future<void> incrementVoteCount() async {
    state = state.copyWith(
      dailyVoteCount: state.dailyVoteCount + 1,
      totalVotes: state.totalVotes + 1,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_votes, state.totalVotes);
    await prefs.setInt(_daily, state.dailyVoteCount);
    await prefs.setString(_day, _today());
  }

  void toggleNotifications() {
    state = state.copyWith(notificationsEnabled: !state.notificationsEnabled);
  }

  /// Forgets the points and preferences kept on this device.
  Future<void> clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in [_points, _votes, _daily, _day, _since]) {
      await prefs.remove(key);
    }
    state = _profileOf(ref.read(accountServiceProvider).user, UserProfile.empty());
  }
}
