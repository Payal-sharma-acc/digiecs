import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_api.dart';
import '../models/request/admin_self_task/marigold_admin_self_task_request.dart';
import '../workFlow/MarigoldAdminAddSelfTaskWorkflow.dart';
import 'app_theme.dart';

class MarigoldAdminSelfTaskAssignPage extends StatefulWidget {
  const MarigoldAdminSelfTaskAssignPage({super.key});

  @override
  _MarigoldAdminSelfTaskAssignPageState createState() =>
      _MarigoldAdminSelfTaskAssignPageState();
}

class _MarigoldAdminSelfTaskAssignPageState
    extends State<MarigoldAdminSelfTaskAssignPage> {
  TextEditingController taskNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;
  DateTime? targetDate;
  DateTime? dueDate;
  String? userId;
  String? userName;

  @override
  void initState() {
    super.initState();
    _loadUserData();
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

  Future<void> assignTask() async {
    setState(() {
      isLoading = true;
    });
    if (taskNameController.text.isEmpty ||
        // descriptionController.text.isEmpty ||
        targetDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields.")));
      setState(() {
        isLoading = false;
      });
      return;
    }

    MarigoldAdminSelfTaskRequest taskForAssign = MarigoldAdminSelfTaskRequest(
      taskName: taskNameController.text,
      description: descriptionController.text,
      targetDate: targetDate!.toIso8601String(),
      currentDate: targetDate!.toIso8601String(),
      endDate: null,
      status: 'Pending',
      AssignTo: userId!,
    );

    MarigoldAdminAddSelfTaskWorkflow taskassignworkflow =
        MarigoldAdminAddSelfTaskWorkflow();
    var response = await taskassignworkflow.performAddTaskApi(taskForAssign);
    setState(() {
      isLoading = false;
    });
    if (response != null) {
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Task Assigned Successfully!")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to assign task.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assign Self Task",
            style:
                TextStyle(color: Colors.black, fontFamily: AppTheme.fontName)),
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
                    label: "Target Date & Time",
                    onDateSelected: (date) {
                      setState(() {
                        targetDate = date;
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
