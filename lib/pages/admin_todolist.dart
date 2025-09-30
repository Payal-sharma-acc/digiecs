import 'dart:convert';
import 'package:digicode/models/admin_to_do_list.dart';
import 'package:digicode/pages/admin_self_task_assign.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_api.dart';
import '../services/httphelper.dart';
import '../utils/Utils.dart';
import '../workFlow/AdminToDoListWorkflow.dart';
import 'app_theme.dart';
import 'marigold_admin_self_task_assign.dart';

class AdminToDoListPage extends StatefulWidget {
  const AdminToDoListPage({super.key});

  @override
  _AdminToDoListPageState createState() => _AdminToDoListPageState();
}

class _AdminToDoListPageState extends State<AdminToDoListPage> {
  List<AdminToDoList> tasks = [];
  String selectedFilter = "All";
  bool isLoading = false;
  String? userId;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _fetchAllTasks();
  }

  Future<void> _loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      final Map<String, dynamic> decoded = jsonDecode(userJson);
      final loginData = LoginApi.fromJson(decoded);

      setState(() {
        userId = loginData.user.userID;
      });
    }
  }

  Future<void> _fetchAllTasks() async {
    setState(() => isLoading = true);
    LoginApi? userData = await Utils.getSavedLoginData();
    Admintodolistworkflow allTaskWorkflow = Admintodolistworkflow();
    var response = await allTaskWorkflow.callDepartmentAPI(userId!);

    setState(() {
      isLoading = false;
      tasks = response;
    });
  }

  List<AdminToDoList> getFilteredTasks() {
    DateTime now = DateTime.now();

    return tasks.where((task) {
      final DateTime dueDate = task.targetDate;
      final DateTime? endDate = task.endDate;
      final DateTime targetDate = task.targetDate;

      String computedStatus = "Pending";

      if (endDate != null) {
        computedStatus = "Completed";
      } else if (targetDate.isBefore(now)) {
        computedStatus = "Expired";
      } else {
        computedStatus = "Pending";
      }

      if (selectedFilter == "Completed" && computedStatus == "Completed") {
        return true;
      } else if (selectedFilter == "Expired" && computedStatus == "Expired") {
        return true;
      } else if (selectedFilter == "Pending" && computedStatus == "Pending") {
        return true;
      } else if (selectedFilter == "All") {
        return true;
      }

      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tasks List")),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _filterTab("All"),
              _filterTab("Completed"),
              _filterTab("Pending"),
              _filterTab("Expired"),
            ],
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : getFilteredTasks().isEmpty
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "No data for this user",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          _assignSelfTaskButton(),
                        ],
                      )
                    : Column(
                        children: [
                          Expanded(
                            child: ListView(
                              children: getFilteredTasks()
                                  .map((task) => _taskCard(task))
                                  .toList(),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: _assignSelfTaskButton(),
                          ),
                        ],
                      ),
          )
        ],
      ),
    );
  }

  Widget _assignSelfTaskButton() {
    return ElevatedButton(
      onPressed: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const MarigoldAdminSelfTaskAssignPage()),
        );

        if (result == true) {
          _fetchAllTasks();
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4B6EF6),
        padding: const EdgeInsets.symmetric(horizontal: 12),
      ),
      child: const Text(
        'Assign Task to Myself',
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: AppTheme.fontName,
        ),
      ),
    );
  }

  Widget _filterTab(String title) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: selectedFilter == title
              ? const Color(0xFF4B6EF6)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
          style: TextStyle(
              color: selectedFilter == title ? Colors.white : Colors.black,
              fontFamily: AppTheme.fontName,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _taskCard(AdminToDoList task) {
    String status = _getTaskStatus(task);

    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.white, Color(0xFFE3F2FD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(task.taskName,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text("${task.description} ",
                style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 5),
                Text(
                  "Target: ${_formatDate(task.targetDate)}",
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTaskStatusIcon(status),
                Row(
                  children: [
                    if (status == "Pending")
                      ElevatedButton(
                        onPressed: () async {
                          final response = await HttpHelpers.patchRequestNoBody(
                              "https://marigold.digicodesoftware.com/api/AdminTodo/${task.taskID}/complete");
                              // "https://digiecs.digicodesoftware.com/api/AdminTodo/${task.taskID}/complete");
                              //  "https://jswirelinks.digicodesoftware.com/api/AdminTodo/${task.taskID}/complete");

                          if (response != null && response.statusCode == 204) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Task marked as complete")),
                            );
                            _fetchAllTasks();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Failed to mark complete. Code: \${response?.statusCode}")),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: const Text(
                          "Complete",
                          style: TextStyle(
                              color: Colors.white,
                              fontFamily: AppTheme.fontName),
                        ),
                      ),
                    if (status == "Pending" || status == "Completed") ...[
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () async {
                          final response =
                              await HttpHelpers.deleteTask(task.taskID);

                          if (response != null && response.statusCode == 204) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Successfully Deleted")),
                            );
                            _fetchAllTasks();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Failed to delete. Code: \${response?.statusCode}")),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: const Text(
                          "Delete",
                          style: TextStyle(
                              color: Colors.white,
                              fontFamily: AppTheme.fontName),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getTaskStatus(AdminToDoList task) {
    DateTime now = DateTime.now();
    if (task.endDate != null) {
      return "Completed";
    } else if (task.targetDate.isBefore(now)) {
      return "Expired";
    }
    return "Pending";
  }

  Widget _buildTaskStatusIcon(String status) {
    if (status == "Completed") {
      return const Icon(Icons.check_circle, color: Colors.green, size: 24);
    } else if (status == "Expired") {
      return const Icon(Icons.error, color: Colors.red, size: 24);
    } else {
      return const SizedBox.shrink();
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "N/A";
    return DateFormat('EE, dd/MM/yyyy hh:mm a').format(date);
  }
}
