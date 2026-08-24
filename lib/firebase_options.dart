// File generated for Firebase Realtime Database project waterhyacinth2-5af47
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return android;
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBHIXVajdVVhST-38wxTNl-v4L1NtrCv3s',
    appId: '1:845204054264:web:d03e5cfa3a1c5f9d615b0d',
    messagingSenderId: '845204054264',
    projectId: 'waterhyacinth2-5af47',
    authDomain: 'waterhyacinth2-5af47.firebaseapp.com',
    databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
    storageBucket: 'waterhyacinth2-5af47.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBHIXVajdVVhST-38wxTNl-v4L1NtrCv3s',
    appId: '1:845204054264:android:d03e5cfa3a1c5f9d615b0d',
    messagingSenderId: '845204054264',
    projectId: 'waterhyacinth2-5af47',
    databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
    storageBucket: 'waterhyacinth2-5af47.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBHIXVajdVVhST-38wxTNl-v4L1NtrCv3s',
    appId: '1:845204054264:ios:d03e5cfa3a1c5f9d615b0d',
    messagingSenderId: '845204054264',
    projectId: 'waterhyacinth2-5af47',
    databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
    storageBucket: 'waterhyacinth2-5af47.firebasestorage.app',
    iosBundleId: 'com.example.iot_app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBHIXVajdVVhST-38wxTNl-v4L1NtrCv3s',
    appId: '1:845204054264:ios:d03e5cfa3a1c5f9d615b0d',
    messagingSenderId: '845204054264',
    projectId: 'waterhyacinth2-5af47',
    databaseURL: 'https://waterhyacinth2-5af47-default-rtdb.firebaseio.com',
    storageBucket: 'waterhyacinth2-5af47.firebasestorage.app',
    iosBundleId: 'com.example.iot_app',
  );
}
