import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/all_task.dart';
import '../models/user_all_task.dart';
import '../utils/Utils.dart';
import '../workFlow/UserAllTaskWorkflow.dart';
import 'admin_mytaskdetails.dart';
import 'admin_mytaskdetailsforupdate.dart';
import 'app_theme.dart';

class AdminMyTaskPage extends StatefulWidget {
  const AdminMyTaskPage({super.key});

  @override
  _AdminMyTaskPageState createState() => _AdminMyTaskPageState();
}

class _AdminMyTaskPageState extends State<AdminMyTaskPage> {
  List<UserAllTask> tasks = [];
  String selectedFilter = "All";
  bool isLoading = false;
  String rawMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchAllTasks();
  }

  Future<void> _fetchAllTasks() async {
    setState(() => isLoading = true);

    final userData = await Utils.getSavedLoginData();
    final allTaskWorkflow = UserAllTaskWorkflow();

    final result =
        await allTaskWorkflow.callUserAllTaskAPI(userData?.user.userID);

    setState(() {
      tasks = result['tasks'] is List<UserAllTask> ? result['tasks'] : [];
      rawMessage = result['raw'] ?? '';
      print(rawMessage);
      isLoading = false;
    });

    if (tasks.isEmpty && rawMessage.isNotEmpty && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(rawMessage),
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  List<UserAllTask> getFilteredTasks() {
    DateTime now = DateTime.now();

    return tasks.where((task) {
      final DateTime? dueDate = task.dueDate;
      final DateTime? endDate = task.endDate;
      final DateTime? targetDate = task.targetDate;
      final DateTime? createDate = task.createDate;

      String computedStatus = "Pending";

      if (endDate != null) {
        computedStatus = "Completed";
      } else if (targetDate != null && targetDate.isBefore(now)) {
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
                : tasks.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                rawMessage,
                                style: const TextStyle(color: Colors.redAccent),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton.icon(
                                onPressed: _fetchAllTasks,
                                icon: const Icon(Icons.refresh),
                                label: const Text("Retry"),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        children: getFilteredTasks()
                            .map((task) => _taskCard(task))
                            .toList(),
                      ),
          ),
        ],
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

  Widget _taskCard(UserAllTask task) {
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
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.taskName,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppTheme.fontName)),
                  const SizedBox(height: 4),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text("Start Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontName)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.createDate) ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                              fontFamily: AppTheme.fontName)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Target Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontName)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.targetDate) ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                              fontFamily: AppTheme.fontName)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Due Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontName)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.dueDate) ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                              fontFamily: AppTheme.fontName)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("End Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontName)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.endDate) ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                              fontFamily: AppTheme.fontName)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Remark:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontName)),
                      const SizedBox(width: 5),
                      Text(task.remark ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                              fontFamily: AppTheme.fontName)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              children: [
                _buildTaskStatusIcon(status),
                const SizedBox(height: 8),
                if (status == "Pending") _buildPopupMenu(task),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getTaskStatus(UserAllTask task) {
    DateTime now = DateTime.now();
    if (task.endDate != null) {
      return "Completed";
    } else if (task.dueDate!.isBefore(now)) {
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

  Widget _buildPopupMenu(UserAllTask task) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == "Submit") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AdminMyTaskdetailsforupdatePage(task: task),
            ),
          );
        } else if (value == "Details") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AdminMyTaskDetailsPage(task: task),
            ),
          );
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: "Submit", child: Text("Submit")),
        const PopupMenuItem(value: "Details", child: Text("Details")),
      ],
      icon: const Icon(Icons.more_vert, color: Colors.black54),
    );
  }

  void _updateTask(AllTask task) {
    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Updating \${task.taskName}")));
  }

  void _showTaskDetails(AllTask task) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Task Details"),
          content:
              const Text("Name: \${task.taskName}\nDue Date: \${task.dueDate}"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Close"),
            )
          ],
        );
      },
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "N/A";
    return DateFormat('EE, dd/MM/yyyy hh:mm a').format(date);
  }
}
