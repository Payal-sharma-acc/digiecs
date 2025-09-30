import 'dart:convert';

import 'package:digicode/pages/home.dart';
import 'package:digicode/pages/home_head.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_api.dart';
import '../models/request/task_for_assign_model.dart';
import '../models/task_master_model.dart';
import '../workFlow/TaskMasterWorkflow.dart';
import '../workFlow/Taskassignworkflow.dart';
import 'app_theme.dart';

class AssignTaskPage extends StatefulWidget {
  final String selectedDepartment;
  final String userName;
  final String userId;
  final String fromPage;

  const AssignTaskPage(
      {super.key,
      required this.selectedDepartment,
      required this.userName,
      required this.userId,
      required this.fromPage});

  @override
  _AssignTaskPageState createState() => _AssignTaskPageState();
}

class _AssignTaskPageState extends State<AssignTaskPage> {
  List<TaskMaster> taskList = [];
  TaskMaster? selectedTask;
  TextEditingController taskNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  bool isLoading = true;
  DateTime? targetDate;
  DateTime? dueDate;
  String? userId;
  String? userName;

  @override
  void initState() {
    super.initState();
    _fetchLoggedInUser();
    fetchTasks(widget.selectedDepartment);
  }

  Future<void> _fetchLoggedInUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      LoginApi loginData = LoginApi.fromJson(jsonDecode(userJson));
      userId = loginData.user.userID;
      userName = loginData.user.name;
      setState(() {
        userName = loginData.user.name ?? '';
        userId = loginData.user.userID;
      });
    }
  }

  Future<void> fetchTasks(String department) async {
    setState(() => isLoading = true);

    Taskmasterworkflow taskmasterworkflow = Taskmasterworkflow();
    var response = await taskmasterworkflow.callTaskAPI(department);

    setState(() {
      isLoading = false;
      taskList = response;
    });
  }

  Future<void> assignTask() async {
    if (taskNameController.text.isEmpty ||
        //descriptionController.text.isEmpty ||
        targetDate == null ||
        dueDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields.")));
      return;
    }

    TaskForAssign taskForAssign = TaskForAssign(
        taskName: taskNameController.text,
        userID: widget.userId,
        description: descriptionController.text,
        targetDate: targetDate!.toIso8601String(),
        dueDate: dueDate!.toIso8601String(),
        AssignedBy: userId!);

    Taskassignworkflow taskassignworkflow = Taskassignworkflow();
    var response = await taskassignworkflow.performTaskAssign(taskForAssign);

    if (response != null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Task Assigned Successfully!")));
      // Navigate to home page and remove all previous pages from stack
      if (widget.fromPage == "HOME") {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
              builder: (context) =>
                  const HomePage()), // Replace with your actual home page widget
          (Route<dynamic> route) => false,
        );
      } else {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
              builder: (context) =>
                  const HeadHomePage()), // Replace with your actual home page widget
          (Route<dynamic> route) => false,
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to assign task.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Assign Task (${widget.userName})",
            style: const TextStyle(
                color: Colors.black, fontFamily: AppTheme.fontName)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRoundedContainer(
              child: TextField(
                controller: taskNameController,
                maxLines: 3,
                decoration:
                    const InputDecoration.collapsed(hintText: "Task Name*"),
              ),
            ),
            const SizedBox(height: 15),
            _buildRoundedContainer(
              child: TextField(
                controller: descriptionController,
                maxLines: 3,
                decoration: const InputDecoration.collapsed(
                    hintText: "Task Description"),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _DateTimePickerField(
                    label: "Target Date",
                    onDateSelected: (date) {
                      setState(() {
                        targetDate = date;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _DateTimePickerField(
                    label: "Due Date",
                    onDateSelected: (date) {
                      setState(() {
                        dueDate = date;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: assignTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4B6EF6),
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("SUBMIT",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: AppTheme.fontName)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoundedContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}

// DateTime Picker Widget
class _DateTimePickerField extends StatefulWidget {
  final String label;
  final Function(DateTime) onDateSelected;

  const _DateTimePickerField(
      {required this.label, required this.onDateSelected});

  @override
  _DateTimePickerFieldState createState() => _DateTimePickerFieldState();
}

class _DateTimePickerFieldState extends State<_DateTimePickerField> {
  DateTime? selectedDateTime;

  Future<void> _selectDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDateTime ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(selectedDateTime ?? DateTime.now()),
      );

      if (pickedTime != null) {
        final DateTime fullDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        setState(() => selectedDateTime = fullDateTime);
        widget.onDateSelected(fullDateTime);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectDateTime(context),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedDateTime != null
                  ? "${selectedDateTime!.day.toString().padLeft(2, '0')}/"
                      "${selectedDateTime!.month.toString().padLeft(2, '0')}/"
                      "${selectedDateTime!.year} "
                      "${selectedDateTime!.hour.toString().padLeft(2, '0')}:"
                      "${selectedDateTime!.minute.toString().padLeft(2, '0')}"
                  : widget.label,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const Icon(Icons.calendar_today, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}
