import 'package:digicode/models/user_all_task.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/request/task_submit/task_submit_by_user.dart';
import '../workFlow/TaskSubmitByUserWorkflow.dart';
import 'app_theme.dart';

class SelfTaskdetailsforupdatePage extends StatefulWidget {
  final UserAllTask task;

  const SelfTaskdetailsforupdatePage({super.key, required this.task});

  @override
  _SelfTaskdetailsforupdatePageState createState() =>
      _SelfTaskdetailsforupdatePageState();
}

class _SelfTaskdetailsforupdatePageState
    extends State<SelfTaskdetailsforupdatePage> {
  late DateTime createdDate;
  late DateTime targetDate;
  late DateTime dueDate;
  late DateTime? completedDate;
  late TextEditingController taskNameController;
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  late TextEditingController taskIdController;
  late TextEditingController remarkController ;

  @override
  void initState() {
    super.initState();
    createdDate = widget.task.createDate!;
    targetDate = widget.task.targetDate!;
    dueDate = widget.task.dueDate!;
    completedDate = widget.task.endDate;
    taskNameController = TextEditingController(text: widget.task.taskName);
    //nameController = TextEditingController(text: widget.task.taskName);
   // remarkController = TextEditingController(text: widget.task.remark);
    descriptionController =
        TextEditingController(text: widget.task.description);
    remarkController =
        TextEditingController(text: widget.task.remark);
    taskIdController =
        TextEditingController(text: widget.task.taskID.toString());
  }

  @override
  void dispose() {
    taskNameController.dispose();
    //nameController.dispose();
    descriptionController.dispose();
    remarkController.dispose();
    super.dispose();
  }
  Future<void> submitTask() async {
    TaskSubmitByUser taskSubmitByUser = TaskSubmitByUser(
      taskId: widget.task.taskID,
      remark: remarkController.text.trim(),
    );

    TaskSubmitByUserWorkflow taskSubmitByUserWorkflow =
    TaskSubmitByUserWorkflow();
    var response =
    await taskSubmitByUserWorkflow.callTaskSubmitAPI(taskSubmitByUser);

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
          "Submit Task",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold,
              fontFamily: AppTheme.fontName),
        ),
        actions: const [
          // TextButton(
          //   onPressed: () {},
          //   child: const Text("Update",
          //       style: TextStyle(color: Colors.white, fontSize: 16)),
          // ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Row(
            //   children: [
            //     Expanded(
            //         child: CustomTextField(
            //             controller: taskIdController, readOnly: true)),
            //     const SizedBox(width: 10),
            //     Expanded(
            //         child: CustomTextField(
            //             controller: nameController, readOnly: true)),
            //   ],
            // ),
            // const SizedBox(height: 10),
            // CustomTextField(controller: nameController, readOnly: true),
            const SizedBox(height: 10),
            CustomTextField(controller: taskNameController, readOnly: true),
            const SizedBox(height: 10),
            CustomTextField(
                controller: descriptionController,
                readOnly: true,
                maxLines: 3),
            const SizedBox(height: 20),
            const SizedBox(height: 10),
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
                  style: TextStyle(fontSize: 16, color: Colors.white,
                      fontFamily: AppTheme.fontName)),
            ),
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.all(12),
            //   decoration: BoxDecoration(
            //     border: Border.all(color: Colors.grey.shade300),
            //     borderRadius: BorderRadius.circular(8),
            //   ),
            //   child: const Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //     children: [
            //       Text("Uploaded File", style: TextStyle(fontSize: 16, color: Colors.black54)),
            //       Icon(Icons.folder, color: Colors.black54),
            //     ],
            //   ),
            // ),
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
  final TextEditingController controller;
  final int maxLines;
  final bool readOnly; // Add this

  const CustomTextField(
      {super.key,
      required this.controller,
      this.maxLines = 1,
      this.readOnly = false});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      readOnly: readOnly, // Apply readOnly property
      decoration: InputDecoration(
        hintText: "Enter text",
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
