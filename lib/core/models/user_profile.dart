class UserProfile {
  final String id;
  final String username;
  final String email;
  final bool isGuest;
  final int points;
  final int dailyVoteCount;
  final int totalVotes;
  final String? gender;
  final String? ageGroup;
  final List<String> styles;
  final String? preferredFit;
  final DateTime memberSince;
  final bool notificationsEnabled;

  const UserProfile({
    required this.id,
    required this.username,
    required this.email,
    this.isGuest = false,
    this.points = 0,
    this.dailyVoteCount = 0,
    this.totalVotes = 0,
    this.gender,
    this.ageGroup,
    this.styles = const [],
    this.preferredFit,
    required this.memberSince,
    this.notificationsEnabled = true,
  });

  factory UserProfile.empty() => UserProfile(
      id: '', username: 'guest', email: '', isGuest: true, memberSince: DateTime.now());

  String get tier {
    if (points >= 1500) return 'Gold Trendsetter';
    if (points >= 500) return 'Silver Trendsetter';
    return 'Bronze Trendsetter';
  }

  double get tierProgress {
    if (points >= 1500) return 1.0;
    if (points >= 500) return (points - 500) / 1000.0;
    return points / 500.0;
  }

  UserProfile copyWith({
    String? id,
    String? username,
    String? email,
    bool? isGuest,
    int? points,
    int? dailyVoteCount,
    int? totalVotes,
    String? gender,
    String? ageGroup,
    List<String>? styles,
    String? preferredFit,
    DateTime? memberSince,
    bool? notificationsEnabled,
  }) {
    return UserProfile(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      isGuest: isGuest ?? this.isGuest,
      points: points ?? this.points,
      dailyVoteCount: dailyVoteCount ?? this.dailyVoteCount,
      totalVotes: totalVotes ?? this.totalVotes,
      gender: gender ?? this.gender,
      ageGroup: ageGroup ?? this.ageGroup,
      styles: styles ?? this.styles,
      preferredFit: preferredFit ?? this.preferredFit,
      memberSince: memberSince ?? this.memberSince,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

