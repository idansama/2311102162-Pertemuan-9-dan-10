import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'firebase_options.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';
import 'services/push_notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Daftarkan handler untuk notifikasi yang masuk saat aplikasi
  // di background / terminated
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final PushNotificationService _pushService = PushNotificationService();

  @override
  void initState() {
    super.initState();
    // Inisialisasi FCM setelah widget pertama kali dibangun
    _pushService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List + FCM',
      debugShowCheckedModeBanner: false,
      // scaffoldMessengerKey dipakai agar PushNotificationService
      // bisa menampilkan SnackBar dari mana saja.
      scaffoldMessengerKey: PushNotificationService.messengerKey,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
