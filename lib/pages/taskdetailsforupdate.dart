import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/all_task.dart';
import '../models/login_api.dart';
import '../models/request/updateTask/update_task_request.dart';
import '../workFlow/UpdateTaskWorkflow.dart';
import 'app_theme.dart';
import 'home_head.dart';

class TaskdetailsforupdatePage extends StatefulWidget {
  final AllTask task;

  const TaskdetailsforupdatePage({super.key, required this.task});

  @override
  _TaskdetailsforupdatePageState createState() =>
      _TaskdetailsforupdatePageState();
}

class _TaskdetailsforupdatePageState extends State<TaskdetailsforupdatePage> {
  late DateTime createdDate;
  late DateTime targetDate;
  late DateTime dueDate;
  DateTime? completedDate;
  late TextEditingController taskNameController;
  late TextEditingController nameController;
  late TextEditingController descriptionController;

  String? userId;
  String? userName;

  @override
  void initState() {
    super.initState();
    createdDate = widget.task.createDate ?? DateTime.now();
    targetDate = widget.task.targetDate ?? DateTime.now();
    dueDate = widget.task.dueDate ?? DateTime.now();
    completedDate = widget.task.endDate;
    taskNameController = TextEditingController(text: widget.task.taskName ?? '');
    nameController = TextEditingController(text: widget.task.name ?? '');
    descriptionController =
        TextEditingController(text: widget.task.description ?? '');
    _fetchLoggedInUser();
  }

  @override
  void dispose() {
    taskNameController.dispose();
    nameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> _fetchLoggedInUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      LoginApi loginData = LoginApi.fromJson(jsonDecode(userJson));
      setState(() {
        userName = loginData.user.name ?? '';
        userId = loginData.user.userID;
      });
    }
  }

  Future<void> updateTask() async {
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User not loaded yet. Please try again.")),
      );
      return;
    }

    UpdateTaskRequest updateTaskRequest = UpdateTaskRequest(
      taskId: widget.task.taskID ?? 0,
      TaskName: taskNameController.text,
      UserID: widget.task.userID ?? '',
      Description: descriptionController.text,
      TargetDate: targetDate.toIso8601String(),
      DueDate: dueDate.toIso8601String(),
      AssignedBy: userId!,
    );

    UpdateTaskflow updateTaskflow = UpdateTaskflow();
    var response = await updateTaskflow.performUpdateTask(updateTaskRequest);

    if (response != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Task Updated Successfully!")),
      );
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const HeadHomePage()),
        (Route<dynamic> route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update task.")),
      );
    }
  }

  Future<void> _selectDate(
    BuildContext context,
    DateTime initialDate,
    Function(DateTime) onDateSelected,
  ) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null && pickedDate != initialDate) {
      onDateSelected(pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Update Task",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: AppTheme.fontName,
          ),
        ),
        actions: [
          TextButton(
            onPressed: updateTask,
            child: const Text(
              "Update",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: AppTheme.fontName,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(controller: nameController, readOnly: false),
            const SizedBox(height: 10),
            CustomTextField(controller: taskNameController, readOnly: false),
            const SizedBox(height: 10),
            CustomTextField(
              controller: descriptionController,
              readOnly: false,
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: StatusCard(
                    title: "Target",
                    date: targetDate,
                    icon: Icons.assignment,
                    onTap: () => _selectDate(
                      context,
                      targetDate,
                      (date) => setState(() => targetDate = date),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatusCard(
                    title: "Due",
                    date: dueDate,
                    icon: Icons.access_time,
                    onTap: () => _selectDate(
                      context,
                      dueDate,
                      (date) => setState(() => dueDate = date),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  final String title;
  final DateTime? date;
  final IconData icon;
  final VoidCallback? onTap;

  const StatusCard({
    super.key,
    required this.title,
    required this.date,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue, size: 20),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    fontFamily: AppTheme.fontName,
                  ),
                ),
                Text(
                  date != null
                      ? DateFormat('dd, MMM yyyy').format(date!)
                      : "-",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontFamily: AppTheme.fontName,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final int maxLines;
  final bool readOnly;

  const CustomTextField({
    super.key,
    required this.controller,
    this.maxLines = 1,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      readOnly: readOnly,
      decoration: InputDecoration(
        hintText: "Enter text",
        hintStyle: const TextStyle(
          color: Colors.black54,
          fontFamily: AppTheme.fontName,
        ),
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
