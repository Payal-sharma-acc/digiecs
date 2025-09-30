import 'package:digicode/workFlow/AllTaskWorkflow.dart';
import 'package:flutter/material.dart';

import '../models/all_task.dart';
import '../models/login_api.dart';
import '../utils/Utils.dart';
import 'app_theme.dart';

class AllTaskListPage extends StatefulWidget {
  const AllTaskListPage({super.key});

  @override
  _AllTaskListPageState createState() => _AllTaskListPageState();
}

class _AllTaskListPageState extends State<AllTaskListPage> {
  List<AllTask> tasks = [];
  String selectedFilter = "All";
  bool isLoading = false; // To manage loading state

  @override
  void initState() {
    super.initState();
    _fetchAllTasks();
  }

  Future<void> _fetchAllTasks() async {
    setState(() {
      isLoading = true;
    });
    LoginApi? userData = await Utils.getSavedLoginData();
    AllTaskWorkflow allTaskWorkflow = AllTaskWorkflow();
    var response = await allTaskWorkflow.callAllTaskAPI(userData?.user.userID);

    setState(() {
      isLoading = false;
    });

    setState(() {
      tasks = response;
    });
  }

  List<AllTask> getFilteredTasks() {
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

      // Apply selected filter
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
            child: ListView(
              children:
                  getFilteredTasks().map((task) => _taskCard(task)).toList(),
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
          color: selectedFilter == title ? const Color(0xFF4B6EF6) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(title,
            style: TextStyle(
                color: selectedFilter == title ? Colors.white : Colors.black,
                fontFamily: AppTheme.fontName)),
      ),
    );
  }

  Widget _taskCard(AllTask task) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(task.taskName!),
        subtitle: Text(
            "${task.name} - ${task.name}\n${task.createDate} - ${task.dueDate}"),
        trailing: Icon(
            task.endDate != null ? Icons.check_circle : Icons.pending_actions,
            color: task.endDate != null ? Colors.green : Colors.red),
      ),
    );
  }
}
