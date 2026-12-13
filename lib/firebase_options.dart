import 'dart:io' show Platform;
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => Platform.isIOS ? ios : android;

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyANo4whZBhAzul5-8g1qCJe8Y4OqBpG63M',
    appId: '1:452822730772:android:83a1d0a156a09d60b8bf01',
    messagingSenderId: '452822730772',
    projectId: 'votique-giyim',
    storageBucket: 'votique-giyim.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyALXAQ-zBrKH8UiBh4dTfp4q84dqip0Dok',
    appId: '1:452822730772:ios:478a57ad9b1f4732b8bf01',
    messagingSenderId: '452822730772',
    projectId: 'votique-giyim',
    storageBucket: 'votique-giyim.firebasestorage.app',
    iosClientId: '452822730772-ske0nqr8gve35d2hj6qbdc2g8o8dqnvk.apps.googleusercontent.com',
    iosBundleId: 'com.cynorra.votique.app',
  );
}
