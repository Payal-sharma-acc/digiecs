import 'dart:convert';

import 'package:digicode/models/request/change_pwd/change_pwd_request.dart';
import 'package:digicode/workFlow/ChangePwdWorkflow.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/login_api.dart';
import 'app_theme.dart';
import 'login.dart';
import 'package:connectivity_plus/connectivity_plus.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool isTwoFactorEnabled = true;
  bool showCurrentPassword = false;
  bool showNewPassword = false;
  bool showConfirmPassword = false;
  String? userEmail;
  bool isLoading = false;

  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final accentColor = const Color(0xFF4B6EF6);

   Future<bool> _hasInternetConnection() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }


  Future<void> _fetchUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      LoginApi loginData = LoginApi.fromJson(jsonDecode(userJson));
      setState(() {
        userEmail = loginData.user.email ?? '';
      });
    }
  }

  Future<void> changePwd() async {
    setState(() {
      isLoading = true;
      
    });
    if (!await _hasInternetConnection()) {
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("No internet connection. Please try again.")),
    );
    return;
  }
    String currentPassword = currentPasswordController.text.trim();
    String newPassword = newPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (currentPassword.isEmpty) {
      setState(() => isLoading = false);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter current password")),
      );
      return;
    } else if (newPassword.isEmpty) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter new password")),
      );
      return;
    } else if (confirmPassword.isEmpty) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter confirm password")),
      );
      return;
    } else if (newPassword != confirmPassword) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("New password and confirm password do not match")),
      );
      return;
    }

    ChangePwdRequest changePwdRequest = ChangePwdRequest(
      email: userEmail!,
      oldPassword: currentPassword,
      newPassword: newPassword,
    );

    ChangePwdworkflow changePwdworkflow = ChangePwdworkflow();
    var response = await changePwdworkflow.performChangePwd(changePwdRequest);
    setState(() => isLoading = false);
    if (response != null) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(response.message)));

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
            builder: (context) =>
            const LoginPage()), // Replace with your actual home page widget
            (Route<dynamic> route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to change password")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool isObscured,
    required VoidCallback onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily:  AppTheme.fontName)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: isObscured,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            suffixIcon: IconButton(
              icon: Icon(
                isObscured ? Icons.visibility_off : Icons.visibility,
              ),
              onPressed: onToggleVisibility,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change & Update Password"),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPasswordField(
                        label: "Current Password",
                        controller: currentPasswordController,
                        isObscured: !showCurrentPassword,
                        onToggleVisibility: () {
                          setState(() =>
                          showCurrentPassword = !showCurrentPassword);
                        },
                      ),
                      const SizedBox(height: 12),
                      _buildPasswordField(
                        label: "New Password",
                        controller: newPasswordController,
                        isObscured: !showNewPassword,
                        onToggleVisibility: () {
                          setState(() => showNewPassword = !showNewPassword);
                        },
                      ),
                      const SizedBox(height: 12),
                      _buildPasswordField(
                        label: "Confirm Password",
                        controller: confirmPasswordController,
                        isObscured: !showConfirmPassword,
                        onToggleVisibility: () {
                          setState(() =>
                          showConfirmPassword = !showConfirmPassword);
                        },
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : changePwd,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accentColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                            valueColor:
                            AlwaysStoppedAnimation(Colors.white),
                          )
                              : const Text(
                            "Change Password",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,color: Colors.white,
                                fontFamily: AppTheme.fontName),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
