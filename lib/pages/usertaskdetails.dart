import 'package:digicode/models/request/task_submit/task_submit_by_user.dart';
import 'package:digicode/models/user_all_task.dart';
import 'package:digicode/workFlow/TaskSubmitByUserWorkflow.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'app_theme.dart';

class UserTaskDetailsPage extends StatefulWidget {
  final UserAllTask task;
  final String? userName;

  const UserTaskDetailsPage(
      {super.key, required this.task, required this.userName});

  @override
  _UserTaskDetailsPageState createState() => _UserTaskDetailsPageState();
}

class _UserTaskDetailsPageState extends State<UserTaskDetailsPage> {
  late DateTime createdDate;
  late DateTime targetDate;
  late DateTime dueDate;
  late DateTime? completedDate;

  final TextEditingController remarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    createdDate = widget.task.createDate!;
    targetDate = widget.task.targetDate!;
    dueDate = widget.task.dueDate!;
    completedDate = widget.task.endDate;
  }

  Future<void> submitTask() async {
    TaskSubmitByUser taskSubmitByUser = TaskSubmitByUser(
      taskId: widget.task.taskID,
      remark: remarkController.text.trim(),
    );

    TaskSubmitByUserWorkflow taskSubmitByUserWorkflow =  TaskSubmitByUserWorkflow();
    var response = await taskSubmitByUserWorkflow.callTaskSubmitAPI(taskSubmitByUser);

    if (response != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(response)));
      Navigator.pop(context);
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
          "Task Details",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily:  AppTheme.fontName),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: CustomTextField(
                      hintText: widget.task.taskID.toString())),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomTextField(hintText: widget.userName ?? ''),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomTextField(hintText: widget.userName ?? ''),
              const SizedBox(height: 10),
              CustomTextField(hintText: widget.task.taskName),
              const SizedBox(height: 10),
              CustomTextField(hintText: widget.task.description, maxLines: 3),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: StatusCard(
                      title: "Created",
                      date: createdDate,
                      icon: Icons.calendar_today,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StatusCard(
                      title: "Target",
                      date: targetDate,
                      icon: Icons.assignment,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: StatusCard(
                      title: "Due",
                      date: dueDate,
                      icon: Icons.access_time,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: StatusCard(
                      title: "Completed",
                      date: completedDate,
                      icon: Icons.check_circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                 controller: remarkController,
                 maxLines: 3,
                 decoration: InputDecoration(
                  hintText: "Enter your remarks...",
                  hintStyle: const TextStyle(color: Colors.black54, fontFamily:  AppTheme.fontName),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: submitTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4B6EF6),
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("SUBMIT",
                    style: TextStyle(fontSize: 16, color: Colors.white, fontFamily:  AppTheme.fontName)),
              ),
            ],
          ),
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

  const StatusCard(
      {super.key,
        required this.title,
        required this.date,
        required this.icon,
        this.onTap});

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
                        color: Colors.blue, fontFamily:  AppTheme.fontName)),
                Text(
                    date != null
                        ? DateFormat('dd, MMM yyyy').format(date!)
                        : "-",
                    style: const TextStyle(fontSize: 14, color: Colors.black, fontFamily:  AppTheme.fontName)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String hintText;
  final int maxLines;

  const CustomTextField({super.key, required this.hintText, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      readOnly: true,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black54, fontFamily:  AppTheme.fontName),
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
