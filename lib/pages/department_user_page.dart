import 'package:digicode/pages/app_theme.dart';
import 'package:flutter/material.dart';
import '../models/department_user_model.dart';
import '../utils/Utils.dart';
import 'assign_task.dart';

class DepartmentUserPage extends StatefulWidget {
  final String department;
  final String fromPage;

  const DepartmentUserPage(
      {super.key, required this.department, required this.fromPage});

  @override
  _DepartmentUserScreenState createState() => _DepartmentUserScreenState();
}

class _DepartmentUserScreenState extends State<DepartmentUserPage> {
  List<DepartmentUser> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  void fetchUsers() async {
  try {
    print("🔹 Fetching users for department: ${widget.department}");
    List<DepartmentUser> departmentUsers =
        await Utils.getUsersByDepartment(widget.department);
    print("✅ Users fetched: ${departmentUsers.length}");
    setState(() {
      users = departmentUsers;
      isLoading = false;
    });
  } catch (e, stack) {
    print("❌ Error fetching users: $e");
    print(stack);
    setState(() {
      isLoading = false;
    });
  }
}


@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text(widget.department)),
    body: isLoading
        ? const Center(child: CircularProgressIndicator())
        : users.isEmpty
            ? const Center(
                child: Text(
                  'No user found in this department',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: AppTheme.fontName,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white,
                    child: ListTile(
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: CircleAvatar(
                        backgroundColor: Utils.getColorFromName(user.name),
                        child: Text(
                          user.name[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        user.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: AppTheme.fontName,
                        ),
                      ),
                      subtitle: Text(
                        '${user.roleName}  ${user.phone}',
                        style: const TextStyle(
                          fontWeight: FontWeight.normal,
                          fontFamily: AppTheme.fontName,
                        ),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: Colors.blue.shade50,
                        radius: 18,
                        child: IconButton(
                          icon: const Icon(Icons.add,
                              color: Colors.blue, size: 18),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AssignTaskPage(
                                  selectedDepartment: widget.department,
                                  userName: user.name,
                                  userId: user.userID,
                                  fromPage: widget.fromPage,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
  );
}
}