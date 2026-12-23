import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

abstract final class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      _ => throw UnsupportedError('Зөвхөн Android, iOS дэмжинэ'),
    };
  }

  static const android = FirebaseOptions(
    apiKey: 'AIzaSyCTRLc-9-g3CrSYk3Zr0kLbxqK9u5AYOjU',
    appId: '1:837354884831:android:6a2d7906fd0812d278e36a',
    messagingSenderId: '837354884831',
    projectId: 'cargo-app-61cd8',
    storageBucket: 'cargo-app-61cd8.firebasestorage.app',
  );

  static const ios = FirebaseOptions(
    apiKey: 'AIzaSyDq-SGnzpjnWdCddYKu3HJURQGXS_nOH8g',
    appId: '1:837354884831:ios:6a460281e58c7ed578e36a',
    messagingSenderId: '837354884831',
    projectId: 'cargo-app-61cd8',
    storageBucket: 'cargo-app-61cd8.firebasestorage.app',
    iosBundleId: 'com.batmandal.cargoApp',
  );
}
