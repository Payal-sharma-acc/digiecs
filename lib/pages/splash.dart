import 'dart:async';

import 'package:digicode/pages/app_theme.dart';
import 'package:digicode/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../workFlow/LoginWorkflow.dart';
import 'home.dart';
import 'home_head.dart';
import 'home_user.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  String _fcmToken = '';
  @override
  void initState() {
    super.initState();
    //  Navigate to HomeScreen after 3 seconds

    checkRememberedLogin();
  }
  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('fcm_token') ?? 'Token not found';
    setState(() {
      _fcmToken = token;
    });
  }

  void checkRememberedLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final remember = prefs.getBool('remember_me') ?? false;
     print("$remember");
    if (remember) {
      final email = prefs.getString('saved_email');
      print("$email");
      final password = prefs.getString('saved_password');
      print("$password");

      if (email != null && password != null) {
        final loginWorkflow = LoginWorkflow();
        final response = await loginWorkflow.performLogin(email, password, _fcmToken);

        if (response != null) {
          if (response.user.roleName == "Admin") {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
          } else if (response.user.deptHead == true) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HeadHomePage()));
          } else {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeUserPage()));
          }
          return;
        }
      }
    }
    else{
      Timer(const Duration(seconds: 3), () {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const LoginPage()));
      });
    }

  }

  // Track the expanded state of each card
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFFFFFFFF), // Background color (dark blue)
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top section
            Padding(
              padding: const EdgeInsets.only(top: 150),
              child: Column(
                children: [
                  const Text(
                    "",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppTheme.fontName),
                  ),
                  const SizedBox(height: 80),
                  Image.asset(
                    'lib/images/logo_dc.png', // Replace with your logo image
                    width: 250,
                    height: 250,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // Footer section
            const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  Text(
                    "©2025 DIGICODE. All Right Reserved",
                    style: TextStyle(
                    fontFamily: AppTheme.fontName,
                      color: Colors.black,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Version 1.0",
                    style: TextStyle(
                    fontFamily: AppTheme.fontName,
                      color: Colors.black,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
