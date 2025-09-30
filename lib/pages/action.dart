import 'package:digicode/models/actionmodel.dart';
import 'package:digicode/models/all_task.dart';
import 'package:digicode/pages/taskdetailsforupdate.dart';
import 'package:digicode/workFlow/actionworkflow.dart';
import 'package:digicode/workFlow/rejectworkflow.dart';
import 'package:digicode/workFlow/approveworkflow.dart';
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'package:intl/intl.dart';

class action extends StatefulWidget {
  const action({super.key});

  @override
  State<action> createState() => _actionState();
}

class _actionState extends State<action> {
  List<ActionModel> pendingTasks = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchPendingTasks();
  }

  Future<void> fetchPendingTasks() async {
    setState(() => isLoading = true);
    try {
      final tasks = await actionworkflow().getPendingTasks();
      setState(() => pendingTasks = tasks);
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error fetching tasks: $e")));
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _showRejectConfirmation(int approvalId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmation'),
        content: const Text('Are you sure you want to reject this task?'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Reject'),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirm == true) _rejectTask(approvalId);
  }

  Future<void> _rejectTask(int approvalId) async {
    _showLoader();
    final workflow = RejectWorkflow();
    final response = await workflow.rejectTask(approvalId);
    Navigator.pop(context);

    if (response != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text(response['message'] ?? 'Task rejected successfully!')),
      );
      fetchPendingTasks();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to reject task!')));
    }
  }

  Future<void> _approveTask(ActionModel task) async {
    _showLoader();

    try {
      final workflow = approveworkflow();
      final success = await workflow.approveTaskLimit(task.approvalId);
      Navigator.pop(context);

      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('❌ Failed to approve task!')));
        return;
      }
      final fullDetails = await actionworkflow().getTaskDetails(task.taskId);
      final originalTask = task.toAllTask();

      final updatedTask = originalTask.copyWith(
        taskName: originalTask.taskName,
        description: originalTask.description,
        name: originalTask.name,
        userID: task.userId,
        targetDate: fullDetails?.targetDate != null
            ? DateTime.tryParse(fullDetails!.targetDate)
            : originalTask.targetDate,
        dueDate: fullDetails?.dueDate != null
            ? DateTime.tryParse(fullDetails!.dueDate)
            : originalTask.dueDate,
      );

      print(' Updated Task before navigation:');
      print('Task ID: ${updatedTask.taskID}');
      print('Task Name: ${updatedTask.taskName}');
      print('Description: ${updatedTask.description}');
      print('User ID: ${updatedTask.userID}');

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TaskdetailsforupdatePage(task: updatedTask),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' Task Approved: ${task.approvalId}')),
      );
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  void _showLoader() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pending Task Requests")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : pendingTasks.isEmpty
              ? const Center(child: Text("No pending tasks found"))
              : ListView.builder(
                  itemCount: pendingTasks.length,
                  itemBuilder: (context, index) {
                    final task = pendingTasks[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Task ID: ${task.approvalId}",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontFamily: AppTheme.fontName),
                            ),
                            PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert),
                              onSelected: (value) {
                                if (value == "approve") {
                                  _approveTask(task);
                                } else if (value == "reject") {
                                  _showRejectConfirmation(task.approvalId);
                                }
                              },
                              itemBuilder: (context) => const [
                                PopupMenuItem(
                                    value: "approve", child: Text("Approve")),
                                PopupMenuItem(
                                    value: "reject", child: Text("Reject")),
                              ],
                            ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("User ID: ${task.userId}"),
                            Text("Remark: ${task.remark}"),
                            Text("Task Name: ${task.toAllTask().taskName}"),
                            Text(
                                "Description: ${task.toAllTask().description}"),
                            Text("Status: ${task.status}"),
                            Text(
                              "Date: ${DateFormat('dd/MM/yyyy hh:mm a').format(task.requestDate)}",
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
