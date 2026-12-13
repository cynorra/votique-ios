class VoteRecord {
  final String id;
  final String itemId;
  final bool isBuy;
  final int dwellTimeMs;
  final bool isValidMetric;
  final String? passReason;
  final DateTime timestamp;
  final int earnedPoints;

  const VoteRecord({
    required this.id,
    required this.itemId,
    required this.isBuy,
    required this.dwellTimeMs,
    required this.isValidMetric,
    this.passReason,
    required this.timestamp,
    required this.earnedPoints,
  });

  VoteRecord copyWith({
    String? id,
    String? itemId,
    bool? isBuy,
    int? dwellTimeMs,
    bool? isValidMetric,
    String? passReason,
    DateTime? timestamp,
    int? earnedPoints,
  }) {
    return VoteRecord(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      isBuy: isBuy ?? this.isBuy,
      dwellTimeMs: dwellTimeMs ?? this.dwellTimeMs,
      isValidMetric: isValidMetric ?? this.isValidMetric,
      passReason: passReason ?? this.passReason,
      timestamp: timestamp ?? this.timestamp,
      earnedPoints: earnedPoints ?? this.earnedPoints,
    );
  }
}

