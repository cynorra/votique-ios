/// A design submitted by a member of the community.
class ClothingItem {
  final String id;
  final String authorUid;
  final String authorName;
  final String title;
  final String description;
  final String category; // 'tshirt', 'hoodie', 'sweatshirt', 'jacket'
  /// Photo as base64 (no data: prefix); designs have one photo.
  final String image;
  final String status; // 'pending', 'approved', 'rejected'
  final int totalVotes;
  final int buyVotes;

  const ClothingItem({
    required this.id,
    required this.authorUid,
    required this.authorName,
    required this.title,
    this.description = '',
    required this.category,
    required this.image,
    this.status = 'approved',
    this.totalVotes = 0,
    this.buyVotes = 0,
  });

  factory ClothingItem.fromMap(String id, Map<String, dynamic> data) =>
      ClothingItem(
        id: id,
        authorUid: data['authorUid'] as String? ?? '',
        authorName: data['authorName'] as String? ?? '',
        title: data['title'] as String? ?? '',
        description: data['description'] as String? ?? '',
        category: data['category'] as String? ?? 'tshirt',
        image: data['image'] as String? ?? '',
        status: data['status'] as String? ?? 'pending',
        totalVotes: (data['totalVotes'] as num?)?.toInt() ?? 0,
        buyVotes: (data['buyVotes'] as num?)?.toInt() ?? 0,
      );

  double get approvalRate =>
      totalVotes == 0 ? 0.0 : (buyVotes / totalVotes) * 100;
}
