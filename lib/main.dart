import 'package:digicode/pages/splash.dart';
import 'package:flutter/material.dart';
import 'firebase/firebase_api.dart';
import 'package:firebase_core/firebase_core.dart';

import 'test_utils/ssl_test.dart'; 

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  testConnection(); 

  try {
    await Firebase.initializeApp(); 
    await FirebaseApi.initNotifications();
  } catch (e, stack) {
    debugPrint("🔥 Firebase Init Error: $e\n$stack");
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [routeObserver],
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const Splash(),
    );
  }
}
