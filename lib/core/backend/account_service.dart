import 'dart:io' show Platform;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'design_repository.dart';

/// Apple, Google or guest sign-in on Firebase. A guest who signs in keeps
/// their votes by linking the new credential to the guest account.
class AccountService {
  AccountService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;
  final FirebaseAuth _auth;
  bool _googleReady = false;

  User? get user => _auth.currentUser;
  bool get isGuest => user?.isAnonymous ?? true;
  Stream<User?> get changes => _auth.userChanges();

  Future<void> signInAsGuest() async {
    if (_auth.currentUser == null) await _auth.signInAnonymously();
  }

  AppleAuthProvider get _apple => AppleAuthProvider()
    ..addScope('email')
    ..addScope('name');

  Future<void> signInWithApple() async {
    final current = _auth.currentUser;
    if (current != null && current.isAnonymous) {
      try {
        await current.linkWithProvider(_apple);
        return;
      } on FirebaseAuthException catch (e) {
        if (e.code != 'credential-already-in-use') rethrow;
      }
    }
    await _auth.signInWithProvider(_apple);
  }

  Future<AuthCredential> _googleCredential() async {
    if (!_googleReady) {
      await GoogleSignIn.instance.initialize();
      _googleReady = true;
    }
    final account = await GoogleSignIn.instance.authenticate();
    return GoogleAuthProvider.credential(idToken: account.authentication.idToken);
  }

  Future<void> signInWithGoogle() async {
    final credential = await _googleCredential();
    final current = _auth.currentUser;
    if (current != null && current.isAnonymous) {
      try {
        await current.linkWithCredential(credential);
        return;
      } on FirebaseAuthException catch (e) {
        if (e.code != 'credential-already-in-use') rethrow;
      }
    }
    await _auth.signInWithCredential(credential);
  }

  Future<void> signOut() async {
    await _auth.signOut();
    if (_googleReady) await GoogleSignIn.instance.signOut();
  }

  /// Confirms identity again (required by Firebase and, for Apple, to revoke
  /// the token), then removes the data and the account.
  Future<void> deleteAccount(DesignRepository designs) async {
    final current = _auth.currentUser;
    if (current == null) return;
    final providers = current.providerData.map((p) => p.providerId);
    if (providers.contains('apple.com')) {
      final again = await current.reauthenticateWithProvider(_apple);
      final code = again.additionalUserInfo?.authorizationCode;
      if (Platform.isIOS && code != null) {
        // Revoking needs the Apple key set up in Firebase. Deleting the
        // account must still go through when it is missing or Apple is down.
        try {
          await _auth.revokeTokenWithAuthorizationCode(code);
        } catch (e) {
          debugPrint('Apple token not revoked: $e');
        }
      }
    } else if (providers.contains('google.com')) {
      await current.reauthenticateWithCredential(await _googleCredential());
    }
    await designs.deleteAllMine();
    await current.delete();
  }
}
