import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/clothing_item.dart';

/// Designs submitted by the community, their votes, reports and blocks.
class DesignRepository {
  DesignRepository({FirebaseFirestore? db, FirebaseAuth? auth})
      : _db = db ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  /// Largest photo (bytes) that still fits the rules once base64 encoded.
  static const maxImageBytes = 200 * 1024;

  String get _uid => _auth.currentUser!.uid;
  CollectionReference<Map<String, dynamic>> get _items => _db.collection('items');
  DocumentReference<Map<String, dynamic>> get _me => _db.collection('users').doc(_uid);

  /// Approved designs, newest first, without the ones from blocked creators.
  Future<List<ClothingItem>> approved({int limit = 40}) async {
    final blocked = await blockedAuthors();
    final snap = await _items.where('status', isEqualTo: 'approved').limit(limit).get();
    final docs = snap.docs.where((d) => !blocked.contains(d.data()['authorUid'])).toList()
      ..sort((a, b) => _millis(b.data()).compareTo(_millis(a.data())));
    return [for (final d in docs) ClothingItem.fromMap(d.id, d.data())];
  }

  /// The signed-in creator's own designs, including ones waiting for review.
  Future<List<ClothingItem>> mine() async {
    final snap = await _items.where('authorUid', isEqualTo: _uid).get();
    final docs = snap.docs.toList()
      ..sort((a, b) => _millis(b.data()).compareTo(_millis(a.data())));
    return [for (final d in docs) ClothingItem.fromMap(d.id, d.data())];
  }

  static int _millis(Map<String, dynamic> data) =>
      (data['createdAt'] as Timestamp?)?.millisecondsSinceEpoch ?? 0;

  Future<void> submit({
    required String title,
    required String description,
    required String category,
    required String authorName,
    required Uint8List photo,
  }) async {
    if (photo.length > maxImageBytes) {
      throw ArgumentError('photo-too-large');
    }
    await _items.add({
      'authorUid': _uid,
      'authorName': authorName,
      'title': title,
      'description': description,
      'category': category,
      'image': base64Encode(photo),
      'status': 'pending',
      'totalVotes': 0,
      'buyVotes': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<Set<String>> votedItemIds() async {
    final snap = await _me.collection('votes').get();
    return {for (final d in snap.docs) d.id};
  }

  /// Records the vote and moves the public counters in one step.
  Future<void> vote(String itemId, {required bool isBuy, String? passReason}) async {
    final batch = _db.batch();
    batch.set(_me.collection('votes').doc(itemId), {
      'isBuy': isBuy,
      'passReason': ?passReason,
      'at': FieldValue.serverTimestamp(),
    });
    batch.update(_items.doc(itemId), {
      'totalVotes': FieldValue.increment(1),
      'buyVotes': FieldValue.increment(isBuy ? 1 : 0),
    });
    await batch.commit();
  }

  Future<void> report(String itemId, String reason) =>
      _db.collection('reports').doc('${_uid}_$itemId').set({
        'itemId': itemId,
        'reporterUid': _uid,
        'reason': reason,
        'at': FieldValue.serverTimestamp(),
      });

  Future<Set<String>> blockedAuthors() async {
    final snap = await _me.collection('blocked').get();
    return {for (final d in snap.docs) d.id};
  }

  Future<void> block(String authorUid) =>
      _me.collection('blocked').doc(authorUid).set({'at': FieldValue.serverTimestamp()});

  /// Removes everything this user owns; used when the account is deleted.
  Future<void> deleteAllMine() async {
    final refs = <DocumentReference>[];
    final own = await _items.where('authorUid', isEqualTo: _uid).get();
    refs.addAll(own.docs.map((d) => d.reference));
    for (final sub in ['votes', 'blocked']) {
      final snap = await _me.collection(sub).get();
      refs.addAll(snap.docs.map((d) => d.reference));
    }
    refs.add(_me);
    for (var i = 0; i < refs.length; i += 400) {
      final batch = _db.batch();
      for (final ref in refs.skip(i).take(400)) {
        batch.delete(ref);
      }
      await batch.commit();
    }
  }
}
