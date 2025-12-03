import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';

import 'screens/home_screen.dart';
import 'services/notification_service.dart';
import 'services/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive and open the expected box used across the app.
  await Hive.initFlutter();
  await Hive.openBox('transactions');

  // Initialize Firebase if available; failures are non-fatal for local-only use.
  try {
    await Firebase.initializeApp();
    // Attempt anonymous sign-in so Firestore writes have a uid.
    await FirebaseService().signInAnon();
  } catch (e) {
    debugPrint('Firebase init/sign-in skipped or failed: $e');
  }

  // Initialize local notifications plugin.
  try {
    await NotificationService().init();
  } catch (e) {
    debugPrint('NotificationService init failed: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Budget Tracker",
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}
