import 'package:digicode/models/user_all_task.dart';
import 'package:digicode/pages/usertaskdetails.dart';
import 'package:digicode/pages/usertaskdetailscompleted.dart';
import 'package:flutter/material.dart';
import 'app_theme.dart';

class UserAllTaskListPage extends StatefulWidget {
  final List<UserAllTask> tasks;
  final String? userName;

  const UserAllTaskListPage(
      {super.key, required this.tasks, required this.userName});

  @override
  _UserAllTaskListPageState createState() => _UserAllTaskListPageState();
}

class _UserAllTaskListPageState extends State<UserAllTaskListPage> {
  String selectedFilter = "All";
  late List<UserAllTask> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = widget.tasks;
  }

  Future<void> _refreshTasks() async {
    
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _tasks = widget.tasks;
    });
  }

  List<UserAllTask> getFilteredTasks() {
    DateTime now = DateTime.now();
    return widget.tasks.where((task) {
      final DateTime? endDate = task.endDate;
      final DateTime? targetDate = task.dueDate;
      String computedStatus = "Pending";
      if (endDate != null) {
        computedStatus = "Completed";
      } else if (targetDate != null && targetDate.isBefore(now)) {
        computedStatus = "Expired";
      }
      if (selectedFilter == "Completed" && computedStatus == "Completed") {
        return true;
      }
      if (selectedFilter == "Expired" && computedStatus == "Expired") {
        return true;
      }
      if (selectedFilter == "Pending" && computedStatus == "Pending") {
        return true;
      }
      if (selectedFilter == "All") return true;
      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        title: const Text('My Tasks', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            const SizedBox(height: 10),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshTasks,
                child: getFilteredTasks().isEmpty
                    ? const Center(child: Text("No tasks available"))
                    : _buildOngoingTasksList(
                        getFilteredTasks(), widget.userName!, context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterTab(String title) {
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
          fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

Widget _buildOngoingTasksHeader() {
  return const Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text("", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ],
  );
}

Widget _buildOngoingTasksList(
    List<UserAllTask> tasks, String userName, BuildContext context) {
  return ListView.builder(
    itemCount: tasks.length,
    itemBuilder: (context, index) {
      final task = tasks[index];

      String status;
      Color statusColor;

      if (task.endDate != null) {
        status = "Completed";
        statusColor = Colors.green;
      } else if (task.dueDate!.isBefore(DateTime.now())) {
        status = "Expired";
        statusColor = Colors.red;
      } else {
        status = "Pending";
        statusColor = Colors.blue;
      }

      return _buildTaskCard(
        id: task.taskID,
        title: task.taskName,
        dueDate: task.dueDate.toString().split(' ')[0],
        targetDate: task.targetDate.toString().split(' ')[0],
        status: status,
        color: statusColor,
        onTap: () {
          if (status == 'Pending') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    UserTaskDetailsPage(task: task, userName: userName),
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => UserCompletedTaskDetailsPage(
                    task: task, userName: userName),
              ),
            );
          }
        },
      );
    },
  );
}

Widget _buildTaskCard({
  required int id,
  required String title,
  required String dueDate,
  required String targetDate,
  required String status,
  required Color color,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      fontFamily: AppTheme.fontName)),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(status,
                      style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontFamily: AppTheme.fontName)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(thickness: 1, color: Colors.grey),
            const SizedBox(height: 8),
            Text("Due Date   : $dueDate",
                style: TextStyle(
                color: Colors.grey[700], fontFamily: AppTheme.fontName)),
            Text("Target Date : $targetDate",
                style: TextStyle(
                color: Colors.grey[700], fontFamily: AppTheme.fontName)),
          ],
        ),
      ),
    ),
  );
}
