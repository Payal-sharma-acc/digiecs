import 'package:digicode/pages/admin_todolist.dart';
import 'package:digicode/workFlow/DepartmentWorkflow.dart';
import 'package:flutter/material.dart';
import '../models/department_model.dart';
import 'admin_my_task.dart';
import 'app_theme.dart';
import 'department_user_page.dart';

class OngoingTasks extends StatefulWidget {
  const OngoingTasks({super.key});

  @override
  OngoingTasksState createState() => OngoingTasksState();
}

class OngoingTasksState extends State<OngoingTasks> {
  Future<List<Department>>? departmentFuture;

  @override
  void initState() {
    super.initState();
    fetchDepartments();
  }

  void fetchDepartments() {
    setState(() {
      departmentFuture = Departmentworkflow().getDepartment();
    });
  }

  void refresh() {
    fetchDepartments();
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
              } else if (snapshot.hasError ||
                  !snapshot.hasData ||
                  snapshot.data!.isEmpty) {
                return const Center(child: Text("No Departments Found"));
              }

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

              final tasks = [
                /* {"title": "To-Do List", "color": Colors.pink.shade100},
                {"title": "My Task", "color":  const Color(0xFFdcfce7),},*/
                ...List.generate(snapshot.data!.length, (index) {
                  final dept = snapshot.data![index];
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
        if (title == "To-Do List") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AdminToDoListPage(),
            ),
          );
        } else if (title == "My Task") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AdminMyTaskPage(),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DepartmentUserPage(department: title, fromPage: "HOME"),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    softWrap: true,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppTheme.fontName,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Row(
              children: [],
            ),
          ],
        ),
      ),
    );
  }
}
