import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/login_api.dart';
import 'app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController codeController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
 // final TextEditingController dobController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController positionController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      final Map<String, dynamic> decoded = jsonDecode(userJson);
      final loginData = LoginApi.fromJson(decoded);

      setState(() {
        codeController.text = loginData.user.userID ?? '';
        nameController.text = loginData.user.name ?? '';
        phoneController.text = loginData.user.phone ?? '';
       // dobController.text = loginData.user.email ?? '';
        departmentController.text = loginData.user.departments.first ?? '';
        positionController.text = loginData.user.roleName ?? '';
        emailController.text = loginData.user.email ?? '';
        addressController.text = loginData.user.address ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding:
                const EdgeInsets.only(top: 30, left: 10, right: 10, bottom: 20),
            // decoration: const BoxDecoration(
            //   gradient: LinearGradient(
            //     colors: [Color(0xFF6A88FF), Color(0xFFBBAAFF)],
            //     begin: Alignment.topLeft,
            //     end: Alignment.bottomRight,
            //   ),
            // ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "Profile",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontFamily: AppTheme.fontName),
                    ),
                  ),
                ),
                const SizedBox(width: 68),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(0, 3)),
                  ],
                ),
                child: Column(
                  children: [
                    buildTextField(controller: codeController),
                    buildTextField(controller: nameController),
                    buildTextField(controller: phoneController),
                   // buildTextField(controller: dobController),
                   // buildTextField(controller: departmentController),
                    buildTextField(controller: positionController),
                    buildTextField(controller: emailController),
                    buildTextField(controller: addressController, maxLines: 3),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 40.0),
          //   child: SizedBox(
          //     width: double.infinity,
          //     height: 50,
          //     child: ElevatedButton(
          //       onPressed: () {
          //         // Save logic
          //       },
          //       style: ElevatedButton.styleFrom(
          //         backgroundColor: const Color(0xFFBFCBFF),
          //         shape: RoundedRectangleBorder(
          //             borderRadius: BorderRadius.circular(30)),
          //       ),
          //       child: const Text(
          //         "Save Changes",
          //         style: TextStyle(
          //             color: Colors.white, fontWeight: FontWeight.bold),
          //       ),
          //     ),
          //   ),
          // ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget buildTextField(
      {required TextEditingController controller, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        readOnly: true,
        maxLines: maxLines,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          filled: true,
          fillColor: const Color(0xFFF7F9FF),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        style: const TextStyle(color: Colors.blueAccent),
      ),
    );
  }
}
