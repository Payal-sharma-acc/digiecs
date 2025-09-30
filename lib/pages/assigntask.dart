import 'package:flutter/material.dart';

import 'app_theme.dart';

class AssignTaskPage extends StatefulWidget {
  const AssignTaskPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AssignTaskPageState createState() => _AssignTaskPageState();
}

class _AssignTaskPageState extends State<AssignTaskPage> {
  final TextEditingController _taskNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime? _targetDate;
  DateTime? _reminderDate;

  Future<void> _pickDate(BuildContext context, bool isTargetDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isTargetDate) {
          _targetDate = picked;
        } else {
          _reminderDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {},
        ),
        title: const Text(
          "My To-Do List",
          style: TextStyle(
              color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold,
              fontFamily: AppTheme.fontName),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.shade300, blurRadius: 10, spreadRadius: 2),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Assigning Self Task",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontName),
              ),
              const SizedBox(height: 15),

              // Task Name Input
              TextField(
                controller: _taskNameController,
                decoration: InputDecoration(
                  hintText: "Task Name",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 10),

              // Description Input
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Description",
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none),
                ),
              ),
              const SizedBox(height: 10),

              // Target Date Button
              GestureDetector(
                onTap: () => _pickDate(context, true),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _targetDate == null
                            ? "Set Target Date"
                            : "Target: ${_targetDate!.toLocal()}".split(' ')[0],
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black54, fontFamily:  AppTheme.fontName),
                      ),
                      const Icon(Icons.calendar_today, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Reminder Button
              GestureDetector(
                onTap: () => _pickDate(context, false),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _reminderDate == null
                            ? "Set Reminder"
                            : "Reminder: ${_reminderDate!.toLocal()}"
                                .split(' ')[0],
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black54, fontFamily:  AppTheme.fontName),
                      ),
                      const Icon(Icons.alarm, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Save & Cancel Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4B6EF6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 25, vertical: 12),
                    ),
                    child: const Text("Save",
                        style: TextStyle(fontSize: 16, color: Colors.white,
                            fontFamily: AppTheme.fontName)),
                  ),
                  const SizedBox(width: 15),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Cancel",
                        style: TextStyle(fontSize: 16, color: Colors.blue,
                            fontFamily: AppTheme.fontName)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
