import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return const FirebaseOptions(
        apiKey: "AIzaSyA5dv8fxRCOkuRBE9j8Q1Vx2fdkg_mCt_o",
        authDomain: "tracking-barang-84e49.firebaseapp.com",
        projectId: "tracking-barang-84e49",
        storageBucket: "tracking-barang-84e49.firebasestorage.app",
        messagingSenderId: "883416413611",
        appId: "1:883416413611:web:7bceeef085d89ab5950eee",
      );
    }

    throw UnsupportedError(
      'DefaultFirebaseOptions tidak didukung di platform ini.',
    );
  }
}
