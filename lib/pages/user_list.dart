import 'package:digicode/models/department_user_model.dart';
import 'package:digicode/utils/Utils.dart';
import 'package:flutter/material.dart';
import '../models/login_api.dart';
import 'admin_update_user.dart';
import 'app_theme.dart';

class UserListScreen extends StatefulWidget {
  final String fromPage;

  const UserListScreen({super.key, required this.fromPage});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  late Future<List<DepartmentUser>> _userFuture;
  List<DepartmentUser> allUsers = [];
  List<DepartmentUser> filteredUsers = [];
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';
  String roleName = '';

  @override
  void initState() {
    super.initState();
    _userFuture = Utils.getSavedDepartmentUserData();
    _userFuture.then((data) {
      setState(() {
        allUsers = data;
        filteredUsers = data;
      });
    });
    fetchLoginData();
    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text.toLowerCase();
        filteredUsers = allUsers.where((user) {
          return user.name.toLowerCase().contains(searchQuery) ||
              user.email.toLowerCase().contains(searchQuery) == true ||
              user.userID.toString().contains(searchQuery);
        }).toList();
      });
    });
  }

  void fetchLoginData() async {
    LoginApi? userData = await Utils.getSavedLoginData();
    setState(() {
      roleName = userData!.user.roleName;
      print('role Name$roleName');
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User List")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search by name, email or user ID",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<DepartmentUser>>(
                future: _userFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return const Center(child: Text("Failed to load users"));
                  }

                  if (filteredUsers.isEmpty) {
                    return const Center(child: Text("No users found"));
                  }

                  return ListView.separated(
                    itemCount: filteredUsers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final user = filteredUsers[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.blue.shade100,
                                child: Text(user.name[0].toUpperCase()),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: AppTheme.fontName,
                                      ),
                                    ),
                                    Text(
                                      user.roleName,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontFamily: AppTheme.fontName,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (roleName == "Admin")
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF4B6EF6),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 10),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => UpdateUserScreen(
                                          userId: user.userID,
                                          userName: user.name,
                                          email: user.email ?? '',
                                          contact: user.phone ?? '',
                                          address: user.address ?? '',
                                          designation: user.roleName,
                                          departments: user.departments,
                                          fromPage: widget.fromPage,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Update User",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white,
                                      fontFamily: AppTheme.fontName,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
