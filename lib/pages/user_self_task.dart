import 'package:digicode/models/reschedulestatusmodel.dart';
import 'package:digicode/pages/reschedule.dart';
import 'package:digicode/pages/selftaskdetails.dart';
import 'package:digicode/pages/selftaskdetailsforupdate.dart';
import 'package:digicode/workFlow/reschedulestatusworkflow.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/user_all_task.dart';
import '../utils/Utils.dart';
import '../workFlow/UserAllTaskWorkflow.dart';
import 'app_theme.dart';
import '../../main.dart';

class UserSelfTaskPage extends StatefulWidget {
  const UserSelfTaskPage({super.key});

  @override
  _UserSelfTaskPageState createState() => _UserSelfTaskPageState();
}

class _UserSelfTaskPageState extends State<UserSelfTaskPage> with RouteAware {
  List<UserAllTask> tasks = [];
  String selectedFilter = "All";
  bool isLoading = false;
  String rawMessage = '';
  String? userId;
  String? userName;
  Map<int, reschedulestatusmodel> rescheduleStatuses = {};

  @override
  void initState() {
    super.initState();
    _fetchAllTasks();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    _fetchAllTasks();
  }

  Future<void> _fetchAllTasks() async {
    setState(() => isLoading = true);

    final userData = await Utils.getSavedLoginData();
    userId = userData?.user.userID;

    final allTaskWorkflow = UserAllTaskWorkflow();
    final result =
        await allTaskWorkflow.callUserAllTaskAPI(userData?.user.userID);

    final fetchedTasks =
        result['tasks'] is List<UserAllTask> ? result['tasks'] : <UserAllTask>[];

    setState(() {
      tasks = fetchedTasks;
      rawMessage = result['raw'] ?? '';
    });

    if (tasks.isNotEmpty) {
      final rescheduleWorkflow = RescheduleStatusWorkflow();
      for (var task in tasks) {
        rescheduleWorkflow
            .getRescheduleStatus(task.taskID.toString())
            .then((model) {
          if (mounted && model != null) {
            setState(() {
              rescheduleStatuses[task.taskID] = model;
            });
          }
        });
      }
    }

    setState(() => isLoading = false);

    if (tasks.isEmpty && rawMessage.isNotEmpty && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(rawMessage),
          backgroundColor: Colors.redAccent,
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  List<UserAllTask> getFilteredTasks() {
    DateTime now = DateTime.now();

    return tasks.where((task) {
      final DateTime? endDate = task.endDate;
      final DateTime? targetDate = task.targetDate;

      String computedStatus = "Pending";

      if (endDate != null) {
        computedStatus = "Completed";
      } else if (targetDate != null && targetDate.isBefore(now)) {
        computedStatus = "Expired";
      }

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
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : tasks.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                rawMessage,
                                style:
                                    const TextStyle(color: Colors.redAccent),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton.icon(
                                onPressed: _fetchAllTasks,
                                icon: const Icon(Icons.refresh),
                                label: const Text("Retry"),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        children: getFilteredTasks()
                            .map((task) => _taskCard(task))
                            .toList(),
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
          color: selectedFilter == title
              ? const Color(0xFF4B6EF6)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: selectedFilter == title ? Colors.white : Colors.black,
            fontFamily: AppTheme.fontName,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _taskCard(UserAllTask task) {
    String status = _getTaskStatus(task);

    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.white, Color(0xFFE3F2FD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _taskInfo(task)),
            Column(
              children: [
                _buildTaskStatusIcon(status),
                const SizedBox(height: 8),
                if (status == "Pending") _buildPopupMenu(task),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _taskInfo(UserAllTask task) {
    String rescheduleStatus =
        rescheduleStatuses[task.taskID]?.status ?? "N/A";

    Color statusColor;
    if (rescheduleStatus == "Approved") {
      statusColor = Colors.green;
    } else if (rescheduleStatus == "Rejected") {
      statusColor = Colors.red;
    } else if (rescheduleStatus == "Pending") {
      statusColor = Colors.orange;
    } else {
      statusColor = Colors.grey;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(task.taskName,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontName)),
        const SizedBox(height: 4),
        _infoRow("Start Date:", _formatDate(task.createDate)),
        _infoRow("Target Date:", _formatDate(task.targetDate)),
        _infoRow("Due Date:", _formatDate(task.dueDate)),
        _infoRow("End Date:", _formatDate(task.endDate)),
        _infoRow("Remark:", task.remark ?? ""),
        _infoRow("Reschedule Status:", rescheduleStatus,
            valueColor: statusColor),
      ],
    );
  }

  Widget _infoRow(String label, String value, {Color? valueColor}) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontName)),
        const SizedBox(width: 5),
        Text(value,
            style: TextStyle(
                fontSize: 12,
                color: valueColor ?? Colors.black54,
                fontFamily: AppTheme.fontName)),
      ],
    );
  }

  String _getTaskStatus(UserAllTask task) {
    DateTime now = DateTime.now();
    if (task.endDate != null) {
      return "Completed";
    } else if (task.dueDate != null && task.dueDate!.isBefore(now)) {
      return "Expired";
    }
    return "Pending";
  }

  Widget _buildTaskStatusIcon(String status) {
    if (status == "Completed") {
      return const Icon(Icons.check_circle, color: Colors.green, size: 24);
    } else if (status == "Expired") {
      return const Icon(Icons.error, color: Colors.red, size: 24);
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildPopupMenu(UserAllTask task) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == "Submit") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelfTaskdetailsforupdatePage(task: task),
            ),
          );
        } else if (value == "Details") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SelfTaskDetailsPage(task: task),
            ),
          );
        } else if (value == 'reschedule' && userId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Reschedule(
                userId: userId!,
                taskId: task.taskID.toString(),
              ),
            ),
          );
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: "Submit", child: Text("Submit")),
        const PopupMenuItem(value: "Details", child: Text("Details")),
        const PopupMenuItem(value: "reschedule", child: Text("Reschedule")),
      ],
      icon: const Icon(Icons.more_vert, color: Colors.black54),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "N/A";
    return DateFormat('EE, dd/MM/yyyy hh:mm a').format(date);
  }
}
