import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

/// Service yang membungkus seluruh logika Firebase Cloud Messaging (FCM):
/// - Meminta izin notifikasi (khusus iOS/Android 13+)
/// - Mengambil FCM token (token inilah yang dipakai untuk mengirim
///   notifikasi target lewat Firebase Console / Postman)
/// - Mendengarkan notifikasi saat aplikasi di foreground
/// - Mendengarkan saat notifikasi ditekan dan membuka aplikasi
class PushNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  /// Kunci global ScaffoldMessenger agar bisa menampilkan SnackBar
  /// dari mana saja, termasuk dari handler notifikasi.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  Future<void> initialize() async {
    // 1. Minta izin notifikasi
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    debugPrint('Status izin notifikasi: ${settings.authorizationStatus}');

    // 2. Ambil FCM Token -> tampilkan di console untuk dipakai
    //    saat testing kirim notifikasi via Firebase Console/Postman
    final token = await _messaging.getToken();
    debugPrint('=====================================');
    debugPrint('FCM TOKEN (gunakan untuk uji kirim notifikasi):');
    debugPrint(token);
    debugPrint('=====================================');

    // 3. Tangani notifikasi saat aplikasi berada di FOREGROUND
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Notifikasi diterima (foreground): ${message.messageId}');

      final notification = message.notification;
      if (notification != null) {
        messengerKey.currentState?.showSnackBar(
          SnackBar(
            content: Text(
              '${notification.title ?? ''}\n${notification.body ?? ''}',
            ),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    });

    // 4. Tangani saat notifikasi ditekan dan membuka aplikasi
    //    dari kondisi background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Aplikasi dibuka dari notifikasi: ${message.messageId}');
    });
  }

  /// Mengambil ulang FCM token (opsional, jika dibutuhkan di tempat lain)
  Future<String?> getToken() => _messaging.getToken();
}

/// Handler untuk notifikasi yang masuk saat aplikasi di BACKGROUND
/// atau TERMINATED. Fungsi ini WAJIB berupa top-level function
/// (bukan method di dalam class) agar bisa dipanggil oleh isolate
/// terpisah dari Firebase.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Catatan: Firebase.initializeApp() dipanggil ulang di sini
  // karena handler ini berjalan di isolate terpisah.
  debugPrint('Notifikasi diterima (background): ${message.messageId}');
}
