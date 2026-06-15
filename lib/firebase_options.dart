import 'package:firebase_core/firebase_core.dart';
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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions belum dikonfigurasi untuk platform ini. '
          'Jalankan `flutterfire configure` untuk men-generate ulang file ini.',
        );
    }
  }

  // Catatan: Data Web di bawah ini disamakan dengan Android karena belum ada di JSON.
  // Sebaiknya generate ulang via FlutterFire CLI jika ingin dipakai di Web.
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAC2du-juLS1pgzBDtvjyrHErWWW_T_TsY',
    appId: '1:22437691382:android:9f82e6789bab271090d1d7',
    messagingSenderId: '22437691382',
    projectId: 'flutter-to-do-list-8381a',
    storageBucket: 'flutter-to-do-list-8381a.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAC2du-juLS1pgzBDtvjyrHErWWW_T_TsY',
    appId: '1:22437691382:android:9f82e6789bab271090d1d7',
    messagingSenderId: '22437691382',
    projectId: 'flutter-to-do-list-8381a',
    storageBucket: 'flutter-to-do-list-8381a.firebasestorage.app',
  );

  // Catatan: Data iOS di bawah ini disamakan dengan Android karena belum ada di JSON.
  // Sebaiknya generate ulang via FlutterFire CLI jika ingin dipakai di iOS.
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAC2du-juLS1pgzBDtvjyrHErWWW_T_TsY',
    appId: '1:22437691382:android:9f82e6789bab271090d1d7',
    messagingSenderId: '22437691382',
    projectId: 'flutter-to-do-list-8381a',
    storageBucket: 'flutter-to-do-list-8381a.firebasestorage.app',
    iosBundleId: 'com.example.flutter_application_1', // Menggunakan package name android sebagai placeholder
  );
}