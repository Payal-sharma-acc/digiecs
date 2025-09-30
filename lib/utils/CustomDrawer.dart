import 'package:digicode/pages/change_password.dart';
import 'package:digicode/pages/login.dart';
import 'package:digicode/pages/notification_page.dart';
import 'package:digicode/pages/profile.dart';
import 'package:digicode/pages/admin_add_new.dart';
import 'package:digicode/pages/terms_conditions.dart';
import 'package:digicode/pages/usersalestracker.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../pages/app_theme.dart';
import 'Utils.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  _CustomDrawerState createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  String userName = '';
  String userRole = '';
  String userId = '';
  static const Color accentColor = Color(0xFF4B6EF6);

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> logoutUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_data');
    await prefs.remove('remember_me');
    await prefs.remove('saved_email');
    await prefs.remove('saved_password');
    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginPage()));
  }

  Future<void> _loadUserData() async {
    final userData = await Utils.getSavedLoginData();
    if (userData != null) {
      setState(() {
        userName = userData.user.name ?? '';
        userRole = userData.user.roleName ?? '';
        userId = userData.user.userID ?? '';
        //  isSalesTrackerEnabled = userData.user.salesTracking ?? false; // ✅
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.transparent,
                    child: ClipOval(
                      child: Image.asset(
                        'lib/images/profile_user.png',
                        fit: BoxFit.cover,
                        width: 80,
                        height: 80,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName.isNotEmpty ? userName : "Loading...",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: AppTheme.fontName),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        userRole.isNotEmpty ? userRole : "",
                        style: const TextStyle(
                            color: Colors.grey, fontFamily: AppTheme.fontName),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(),
            DrawerItem(
              icon: Icons.person_outline,
              title: "My profile",
              subtitle: "View & Manage Profile",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
            DrawerItem(
              icon: Icons.lock_outline,
              title: "Password & Security",
              subtitle: "Change Your Password",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const ChangePasswordScreen()),
                );
              },
            ),
            if (userRole == "Admin")
              DrawerItem(
                icon: Icons.add_box_outlined,
                title: "Add More",
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddNewScreen()),
                  );
                },
              ),
            DrawerItem(
              icon: Icons.notifications_none,
              title: "Notification",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => NotificationsPage(userId: userId)),
                );
              },
            ),
            // Show Sales Tracker only for users who are NOT Admin or HOD
            // if (userRole != "Admin" && userRole != "HOD" && isSalesTrackerEnabled)
            //   DrawerItem(
            //     icon: Icons.track_changes,
            //     title: "Sales Tracker",
            //     onTap: () {
            //       Navigator.pop(context);
            //       Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //             builder: (_) => const Usersalestracker()),
            //       );
            //     },
            //   ),
            DrawerItem(
              icon: Icons.description_outlined,
              title: "Terms & Conditions",
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const TermsAndConditionsScreen()),
                );
              },
            ),
            DrawerItem(
              icon: Icons.logout,
              title: "Log Out",
              onTap: () {
                Navigator.pop(context);
                logoutUser();
              },
              isLogout: true,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final bool isLogout;

  static const Color accentColor = Color(0xFF4B6EF6);

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: accentColor, size: 30),
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.black,
              fontFamily: AppTheme.fontName)),
      subtitle: subtitle != null
          ? Text(subtitle!,
              style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  fontFamily: AppTheme.fontName))
          : null,
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      tileColor: isLogout ? Colors.grey.shade100 : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}
