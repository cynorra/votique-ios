import 'dart:typed_data';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:votique/core/backend/account_service.dart';
import 'package:votique/core/backend/design_repository.dart';
import 'package:votique/features/auth/providers/auth_provider.dart';
import 'package:votique/features/voting/providers/voting_provider.dart';

void main() {
  late FakeFirebaseFirestore db;
  late MockFirebaseAuth auth;
  late DesignRepository repo;

  Future<void> seed(String id, {String author = 'other', String status = 'approved'}) =>
      db.collection('items').doc(id).set({
        'authorUid': author,
        'authorName': author,
        'title': 'Design $id',
        'category': 'tshirt',
        'image': '',
        'status': status,
        'totalVotes': 0,
        'buyVotes': 0,
      });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    db = FakeFirebaseFirestore();
    auth = MockFirebaseAuth(signedIn: true, mockUser: MockUser(uid: 'me'));
    repo = DesignRepository(db: db, auth: auth);
  });

  test('only approved designs from unblocked creators are listed', () async {
    await seed('a');
    await seed('b', status: 'pending');
    await seed('c', author: 'troll');
    await repo.block('troll');
    expect((await repo.approved()).map((i) => i.id), ['a']);
  });

  test('a vote is recorded and counted', () async {
    await seed('a');
    await repo.vote('a', isBuy: true);
    final item = (await repo.approved()).single;
    expect((item.totalVotes, item.buyVotes), (1, 1));
    expect(await repo.votedItemIds(), {'a'});
  });

  test('a submitted design waits for review', () async {
    await repo.submit(
        title: 'Mine', description: '', category: 'hoodie', authorName: 'me',
        photo: Uint8List.fromList([1, 2, 3]));
    expect((await repo.mine()).single.status, 'pending');
    expect(await repo.approved(), isEmpty);
  });

  test('a photo over the limit is refused', () {
    expect(
      repo.submit(
          title: 't', description: '', category: 'tshirt', authorName: 'me',
          photo: Uint8List(DesignRepository.maxImageBytes + 1)),
      throwsArgumentError,
    );
  });

  test('deleting the account data removes designs and votes', () async {
    await seed('a');
    await seed('mine', author: 'me');
    await repo.vote('a', isBuy: false);
    await repo.deleteAllMine();
    expect((await db.collection('items').get()).docs.map((d) => d.id), ['a']);
    expect(await repo.votedItemIds(), isEmpty);
  });

  test('the deck skips voted and own designs and moves on after a vote', () async {
    await seed('a');
    await seed('voted');
    await seed('mine', author: 'me');
    await repo.vote('voted', isBuy: true);
    final container = ProviderContainer(overrides: [
      designRepositoryProvider.overrideWithValue(repo),
      accountServiceProvider.overrideWithValue(AccountService(auth: auth)),
    ]);
    addTearDown(container.dispose);
    await container.read(votingProvider.notifier).load();
    expect(container.read(votingProvider).items.map((i) => i.id), ['a']);
    container.read(votingProvider.notifier).castVote(isBuy: true);
    expect(container.read(votingProvider).isDeckEmpty, isTrue);
    // Let the background saves finish before the container is disposed.
    await Future<void>.delayed(const Duration(milliseconds: 50));
  });
}
