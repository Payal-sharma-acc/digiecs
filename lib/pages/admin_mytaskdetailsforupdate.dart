import 'dart:convert';
import 'package:digicode/models/user_all_task.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_api.dart';
import '../models/request/task_submit/task_submit_by_user.dart';
import '../models/request/updateTask/update_task_request.dart';
import '../workFlow/TaskSubmitByUserWorkflow.dart';
import '../workFlow/UpdateTaskWorkflow.dart';
import 'app_theme.dart';
import 'home_head.dart';

class AdminMyTaskdetailsforupdatePage extends StatefulWidget {
  final UserAllTask task;

  const AdminMyTaskdetailsforupdatePage({super.key, required this.task});

  @override
  _AdminMyTaskdetailsforupdatePageState createState() =>
      _AdminMyTaskdetailsforupdatePageState();
}

class _AdminMyTaskdetailsforupdatePageState
    extends State<AdminMyTaskdetailsforupdatePage> {
  late DateTime createdDate;
  late DateTime targetDate;
  late DateTime dueDate;
  late DateTime? completedDate;
  late TextEditingController taskNameController;
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late TextEditingController taskIdController;
  String? userId;
  String? userName;

  @override
  void initState() {
    super.initState();
    createdDate = widget.task.createDate!;
    targetDate = widget.task.targetDate!;
    dueDate = widget.task.dueDate!;
    completedDate = widget.task.endDate;
    taskNameController = TextEditingController(text: widget.task.description);
    nameController = TextEditingController(text: widget.task.taskName);
    descriptionController = TextEditingController(text: widget.task.remark);
    taskIdController =
        TextEditingController(text: widget.task.taskID.toString());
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
      userId = loginData.user.userID;
      userName = loginData.user.name;
      setState(() {
        userName = loginData.user.name ?? '';
        userId = loginData.user.userID;
      });
    }
  }

  Future<void> submitTask() async {
    TaskSubmitByUser taskSubmitByUser = TaskSubmitByUser(
      taskId: widget.task.taskID,
      remark: descriptionController.text,
    );

    TaskSubmitByUserWorkflow taskSubmitByUserWorkflow =
        TaskSubmitByUserWorkflow();
    var response =
        await taskSubmitByUserWorkflow.callTaskSubmitAPI(taskSubmitByUser);

    if (response != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(response)));
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const HeadHomePage()),
        (Route<dynamic> route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to assign task.")));
    }
  }

  Future<void> _selectDate(BuildContext context, DateTime initialDate,
      Function(DateTime) onDateSelected) async {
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
          "Submit Task",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: AppTheme.fontName,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => submitTask(),
            child: const Text("Submit",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: AppTheme.fontName)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            CustomTextField(controller: nameController, readOnly: true),
            const SizedBox(height: 10),
            CustomTextField(controller: taskNameController, readOnly: true),
            const SizedBox(height: 10),
            CustomTextField(
                controller: descriptionController,
                readOnly: false,
                maxLines: 3),
            const SizedBox(height: 10),
            if (widget.task.departments.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0, bottom: 12),
                child: Text(
                  "Departments: ${widget.task.departments.join(', ')}",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontName,
                  ),
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: StatusCard(
                    title: "Target",
                    date: targetDate,
                    icon: Icons.assignment,
                    onTap: () => _selectDate(context, targetDate,
                        (date) => setState(() => targetDate = date)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatusCard(
                    title: "Due",
                    date: dueDate,
                    icon: Icons.access_time,
                    onTap: () => _selectDate(context, dueDate,
                        (date) => setState(() => dueDate = date)),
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
                Text(title,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                        fontFamily: AppTheme.fontName)),
                Text(
                  date != null ? DateFormat('dd, MMM yyyy').format(date!) : "-",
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
        hintText: "Enter Remarks",
        hintStyle: const TextStyle(
            color: Colors.black54, fontFamily: AppTheme.fontName),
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
