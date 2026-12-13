import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/backend/design_repository.dart';
import '../../../core/models/clothing_item.dart';
import '../../../core/models/vote_record.dart';
import '../../auth/providers/auth_provider.dart';

class VotingState {
  final List<ClothingItem> items;
  final int currentIndex;
  final String selectedCategory; // 'all', 'tshirt', 'hoodie', 'sweatshirt', 'jacket'
  final List<VoteRecord> voteHistory;
  final VoteRecord? lastUndoableVote;
  final ClothingItem? lastUndoableItem;
  final int consecutiveSameVotes;
  final bool? lastVoteDirection; // true = buy, false = pass
  final bool showAttentionCheck;
  final String? attentionCheckAnswer;
  final bool isCheatFlagged;
  final bool loading;
  final bool loadFailed;

  const VotingState({
    required this.items,
    this.currentIndex = 0,
    this.selectedCategory = 'all',
    this.voteHistory = const [],
    this.lastUndoableVote,
    this.lastUndoableItem,
    this.consecutiveSameVotes = 0,
    this.lastVoteDirection,
    this.showAttentionCheck = false,
    this.attentionCheckAnswer,
    this.isCheatFlagged = false,
    this.loading = false,
    this.loadFailed = false,
  });

  ClothingItem? get currentItem {
    final filtered = filteredItems;
    if (currentIndex < filtered.length) {
      return filtered[currentIndex];
    }
    return null;
  }

  List<ClothingItem> get filteredItems {
    if (selectedCategory == 'all') return items;
    return items.where((item) => item.category == selectedCategory).toList();
  }

  bool get isDeckEmpty => currentIndex >= filteredItems.length;

  VotingState copyWith({
    List<ClothingItem>? items,
    int? currentIndex,
    String? selectedCategory,
    List<VoteRecord>? voteHistory,
    VoteRecord? lastUndoableVote,
    bool clearUndoable = false,
    ClothingItem? lastUndoableItem,
    int? consecutiveSameVotes,
    bool? lastVoteDirection,
    bool? showAttentionCheck,
    String? attentionCheckAnswer,
    bool? isCheatFlagged,
    bool? loading,
    bool? loadFailed,
  }) {
    return VotingState(
      items: items ?? this.items,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      voteHistory: voteHistory ?? this.voteHistory,
      lastUndoableVote:
          clearUndoable ? null : (lastUndoableVote ?? this.lastUndoableVote),
      lastUndoableItem:
          clearUndoable ? null : (lastUndoableItem ?? this.lastUndoableItem),
      consecutiveSameVotes:
          consecutiveSameVotes ?? this.consecutiveSameVotes,
      lastVoteDirection: lastVoteDirection ?? this.lastVoteDirection,
      showAttentionCheck: showAttentionCheck ?? this.showAttentionCheck,
      attentionCheckAnswer:
          attentionCheckAnswer ?? this.attentionCheckAnswer,
      isCheatFlagged: isCheatFlagged ?? this.isCheatFlagged,
      loading: loading ?? this.loading,
      loadFailed: loadFailed ?? this.loadFailed,
    );
  }
}

final designRepositoryProvider = Provider<DesignRepository>((ref) => DesignRepository());

final votingProvider =
    NotifierProvider<VotingNotifier, VotingState>(VotingNotifier.new);

class VotingNotifier extends Notifier<VotingState> {
  DateTime _cardShownTimestamp = DateTime.now();

  @override
  VotingState build() {
    _cardShownTimestamp = DateTime.now();
    Future.microtask(load);
    return const VotingState(items: [], loading: true);
  }

  /// Approved designs the user has not voted on yet (and not their own).
  Future<void> load() async {
    state = state.copyWith(loading: true, loadFailed: false);
    try {
      final repo = ref.read(designRepositoryProvider);
      final uid = ref.read(authProvider).id;
      final voted = await repo.votedItemIds();
      final items = (await repo.approved())
          .where((i) => !voted.contains(i.id) && i.authorUid != uid)
          .toList();
      state = state.copyWith(
          items: items, currentIndex: 0, loading: false, clearUndoable: true);
      _cardShownTimestamp = DateTime.now();
    } catch (_) {
      state = state.copyWith(loading: false, loadFailed: true);
    }
  }

  /// Takes a blocked or reported design out of the deck.
  void removeWhere(bool Function(ClothingItem) test) {
    state = state.copyWith(
      items: state.items.where((i) => !test(i)).toList(),
      currentIndex: 0,
      clearUndoable: true,
    );
  }

  void onCardRendered() {
    _cardShownTimestamp = DateTime.now();
  }

  void setCategory(String category) {
    state = state.copyWith(
      selectedCategory: category,
      currentIndex: 0,
      clearUndoable: true,
    );
    _cardShownTimestamp = DateTime.now();
  }

  /// Evaluates vote according to PRD Rules:
  /// - Rule 1: Dwell time >= 700ms (silent rejection if faster)
  /// - Rule 2: Daily cap 50 points
  /// - Rule 3: Anti-cheat 20 consecutive same direction triggers attention check
  void castVote({required bool isBuy, String? passReason}) {
    final item = state.currentItem;
    if (item == null) return;

    final dwellTimeMs =
        DateTime.now().difference(_cardShownTimestamp).inMilliseconds;
    final user = ref.read(authProvider);

    // Dwell Time Filter
    final bool isValidDwellTime = dwellTimeMs >= 700;

    // Daily Quota (max 50 points-earning votes/day)
    final bool isUnderDailyPointsCap = user.dailyVoteCount < 50;

    // Points earned
    int earnedPoints = 0;
    if (isValidDwellTime && isUnderDailyPointsCap && !state.isCheatFlagged) {
      earnedPoints = 10;
      if (!isBuy && passReason != null) {
        earnedPoints += 2; // Pass reason feedback bonus
      }
      ref.read(authProvider.notifier).addPoints(earnedPoints);
    }
    ref.read(authProvider.notifier).incrementVoteCount();

    // Consecutive vote tracking for anti-cheat
    int consecutive = state.consecutiveSameVotes;
    if (state.lastVoteDirection == isBuy) {
      consecutive += 1;
    } else {
      consecutive = 1;
    }

    // Saved in the background; a failed write only means the design comes back.
    ref
        .read(designRepositoryProvider)
        .vote(item.id, isBuy: isBuy, passReason: passReason)
        .catchError((_) {});

    bool triggerAttentionCheck = false;
    String? checkAnswer;
    if (consecutive >= 20) {
      triggerAttentionCheck = true;
      checkAnswer = item.title;
      consecutive = 0;
    }

    final record = VoteRecord(
      id: 'v_${DateTime.now().millisecondsSinceEpoch}',
      itemId: item.id,
      isBuy: isBuy,
      dwellTimeMs: dwellTimeMs,
      isValidMetric: isValidDwellTime && !state.isCheatFlagged,
      passReason: passReason,
      timestamp: DateTime.now(),
      earnedPoints: earnedPoints,
    );

    state = state.copyWith(
      currentIndex: state.currentIndex + 1,
      voteHistory: [...state.voteHistory, record],
      lastUndoableVote: record,
      lastUndoableItem: item,
      consecutiveSameVotes: consecutive,
      lastVoteDirection: isBuy,
      showAttentionCheck: triggerAttentionCheck,
      attentionCheckAnswer: checkAnswer,
    );

    _cardShownTimestamp = DateTime.now();
  }

  void submitPassFeedback(String reason) {
    if (state.lastUndoableVote != null && !state.lastUndoableVote!.isBuy) {
      ref.read(authProvider.notifier).addPoints(2);
      final updatedVote = state.lastUndoableVote!.copyWith(
        passReason: reason,
        earnedPoints: state.lastUndoableVote!.earnedPoints + 2,
      );
      state = state.copyWith(lastUndoableVote: updatedVote);
    }
  }

  void answerAttentionCheck(bool isCorrect) {
    state = state.copyWith(
      showAttentionCheck: false,
      isCheatFlagged: !isCorrect,
    );
  }

}
