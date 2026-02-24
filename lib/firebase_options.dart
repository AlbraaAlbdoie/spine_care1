
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.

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
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCq8rLoGA0oWiKITPcI7H8a7grVTXay5n8',
    appId: '1:372043200200:web:d3df2f460a7e6c23d317fd',
    messagingSenderId: '372043200200',
    projectId: 'lec-33b11',
    authDomain: 'lec-33b11.firebaseapp.com',
    storageBucket: 'lec-33b11.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCBvpr8cxsCNjoiegpGoqGz_LqNP4TfHzI',
    appId: '1:372043200200:android:e8293fe449f2a7efd317fd',
    messagingSenderId: '372043200200',
    projectId: 'lec-33b11',
    storageBucket: 'lec-33b11.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBDqxEybZG5_MsS71pQRaQruLf74gtSvVE',
    appId: '1:372043200200:ios:066fea53a6e3b5e8d317fd',
    messagingSenderId: '372043200200',
    projectId: 'lec-33b11',
    storageBucket: 'lec-33b11.firebasestorage.app',
    iosBundleId: 'com.example.spineCare',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBDqxEybZG5_MsS71pQRaQruLf74gtSvVE',
    appId: '1:372043200200:ios:066fea53a6e3b5e8d317fd',
    messagingSenderId: '372043200200',
    projectId: 'lec-33b11',
    storageBucket: 'lec-33b11.firebasestorage.app',
    iosBundleId: 'com.example.spineCare',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCq8rLoGA0oWiKITPcI7H8a7grVTXay5n8',
    appId: '1:372043200200:web:14e3094596ada3b0d317fd',
    messagingSenderId: '372043200200',
    projectId: 'lec-33b11',
    authDomain: 'lec-33b11.firebaseapp.com',
    storageBucket: 'lec-33b11.firebasestorage.app',
  );
}
