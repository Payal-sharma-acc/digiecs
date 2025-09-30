import 'package:digicode/pages/user_self_task.dart';
import 'package:digicode/workFlow/DepartmentWorkflow.dart';
import 'package:flutter/material.dart';
import '../models/department_model.dart';
import '../models/login_api.dart';
import '../utils/Utils.dart';
import 'app_theme.dart';
import 'department_user_page.dart';

class HeadOngoingTasks extends StatefulWidget {
  const HeadOngoingTasks({super.key});

  @override
  _HeadOngoingTasksState createState() => _HeadOngoingTasksState();
}

class _HeadOngoingTasksState extends State<HeadOngoingTasks> {
  Future<List<Department>>? departmentFuture;
  List<String> userDepartments = [];
  String? userRole;

  @override
  void initState() {
    super.initState();
    fetchDepartmentsOfUser();
  }

  void fetchDepartmentsOfUser() async {
    LoginApi? userData = await Utils.getSavedLoginData();
    List<String>? departments = userData?.user.departments;
    String? role = userData?.user.roleName;

    print('Departments: $departments');
    print('Role: $role');

    setState(() {
      userDepartments = departments ?? [];
      userRole = role ?? "";
      departmentFuture = Departmentworkflow().getDepartment();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 16, right: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Ongoing Tasks",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTheme.fontName,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: FutureBuilder<List<Department>>(
            future: departmentFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("No Departments Found"));
              }

              final allDepartments = snapshot.data!;

              // ✅ Admin sees all departments
              // ✅ HOD sees only assigned departments
              final filteredDepartments = (userRole == 'Admin')
                  ? allDepartments
                  : allDepartments
                      .where((dept) => userDepartments.contains(dept.deptName))
                      .toList();

              final colorList = [
                const Color(0xFFdbeafe),
                const Color(0xFFf3e8ff),
                const Color(0xFFdcfce7),
                const Color(0xFFffe4e6),
                const Color(0xFFfef3c7),
                const Color(0xFFfbdbbf),
                const Color(0xFFe3cfd4),
                const Color(0xFFffb0b0),
                const Color(0xFFfee1e1),
                const Color(0xFFcfe5df),
              ];

              // ✅ Create task cards based on role
              final tasks = [
                {"title": "My Tasks", "color": Colors.pink.shade100},
                ...List.generate(filteredDepartments.length, (index) {
                  final dept = filteredDepartments[index];
                  final color = colorList[index % colorList.length];
                  return {"title": dept.deptName, "color": color};
                }),
              ];

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return _taskCard(
                    tasks[index]["title"] as String,
                    tasks[index]["color"] as Color,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _taskCard(String title, Color color) {
    return GestureDetector(
      onTap: () {
        if (title == "My Tasks") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const UserSelfTaskPage(),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DepartmentUserPage(
                department: title,
                fromPage: "HEAD_HOME",
              ),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontName,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _avatar(String url) {
    return CircleAvatar(
      radius: 12,
      backgroundImage: NetworkImage(url),
    );
  }
}
