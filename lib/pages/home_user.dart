import 'dart:convert';
import 'package:digicode/models/reschedulestatusmodel.dart';
import 'package:digicode/pages/reschedule.dart';
import 'package:digicode/pages/user_all_task_list.dart';
import 'package:digicode/pages/usertaskdetails.dart';
import 'package:digicode/pages/usertaskdetailscompleted.dart';
import 'package:digicode/utils/CustomDrawer.dart';
import 'package:digicode/workFlow/reschedulestatusworkflow.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:digicode/models/task_status_model.dart';
import 'package:digicode/models/login_api.dart';
import 'package:fl_chart/fl_chart.dart';

import '../models/user_all_task.dart';
import '../utils/Utils.dart';
import '../workFlow/DashboardWorkflow.dart';
import '../workFlow/UserAllTaskWorkflow.dart';
import 'app_theme.dart';

class HomeUserPage extends StatefulWidget {
  const HomeUserPage({super.key});

  @override
  _HomeUserPageState createState() => _HomeUserPageState();
}

class _HomeUserPageState extends State<HomeUserPage> {
  TaskStatus? taskStatus;
  String? userId;
  String? userName;
  bool isLoading = false;
  List<UserAllTask> tasks = [];
  String rawMessage = '';
  Map<int, reschedulestatusmodel> rescheduleStatuses = {};

  @override
  void initState() {
    super.initState();
    _fetchUserAndDashboardData();
    _fetchAllTasks();
  }

  Future<void> _fetchUserAndDashboardData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('user_data');

    if (userJson != null) {
      LoginApi loginData = LoginApi.fromJson(jsonDecode(userJson));
      userId = loginData.user.userID;
      userName = loginData.user.name;
      setState(() {
        userName = loginData.user.name ?? '';
      });

      if (userId != null) {
        TaskStatus? status = await DashboardWorkflow().getDashboard(userId!);
        setState(() {
          taskStatus = status;
        });
      }
    }
  }

  Future<void> _fetchAllTasks() async {
    setState(() => isLoading = true);

    final userData = await Utils.getSavedLoginData();
    final allTaskWorkflow = UserAllTaskWorkflow();

    final result =
        await allTaskWorkflow.callUserAllTaskAPI(userData?.user.userID);

    setState(() {
      tasks = result['tasks'] is List<UserAllTask> ? result['tasks'] : [];
      rawMessage = result['raw'] ?? '';
      isLoading = false;
    });

    // Fetch reschedule status for each task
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawer(),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 15),
            _buildTaskStatistics(),
            const SizedBox(height: 20),
            _buildOngoingTasksHeader(context, tasks, userName ?? ''),
            const SizedBox(height: 2),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await _fetchUserAndDashboardData();
                  await _fetchAllTasks();
                },
                child: _buildOngoingTasksList(tasks, userName ?? '', context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Text(
              DateFormat('EEEE, dd MMM').format(DateTime.now()).toUpperCase(),
              style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                  fontFamily: AppTheme.fontName),
            ),
            const SizedBox(height: 5),
            Text(
              userName != null ? "Hey $userName" : "Hey,",
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTheme.fontName),
            ),
            const Text(
              "Task Dashboard",
              style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTheme.fontName),
            ),
          ],
        ),
        Builder(
          builder: (context) => GestureDetector(
            onTap: () => Scaffold.of(context).openEndDrawer(),
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.transparent,
              child: ClipOval(
                child: Image.asset(
                  'lib/images/profile_user.png',
                  fit: BoxFit.cover,
                  width: 80,
                  height: 80,
                ),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildTaskStatistics() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildPieChart(),
          Container(width: 1, height: 100, color: Colors.white),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _statusBox("Completed", taskStatus?.completed.toString() ?? "0",
                  const Color(0xFF6CD292)),
              const SizedBox(height: 2),
              _statusBox("Pending", taskStatus?.pending.toString() ?? "0",
                  const Color(0xFFeab309)),
              const SizedBox(height: 2),
              _statusBox("Expired", taskStatus?.expired.toString() ?? "0",
                  const Color(0xFFef4747)),
              const SizedBox(height: 2),
              _statusBox("DUE", taskStatus?.due.toString() ?? "0",
                  const Color(0xFFf97316)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 35,
              sections: [
                _pieChartSection(taskStatus?.completed ?? 0,
                    taskStatus?.total ?? 0, const Color(0xFF6CD292)),
                _pieChartSection(taskStatus?.pending ?? 0,
                    taskStatus?.total ?? 0, const Color(0xFFeab309)),
                _pieChartSection(taskStatus?.expired ?? 0,
                    taskStatus?.total ?? 0, const Color(0xFFef4747)),
                _pieChartSection(taskStatus?.due ?? 0, taskStatus?.total ?? 0,
                    const Color(0xFFf97316)),
              ],
              pieTouchData: PieTouchData(enabled: false),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${taskStatus?.total ?? 0}",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppTheme.fontName),
                  ),
                  const Text(
                    "Total task",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontFamily: AppTheme.fontName),
                  ),
                ],
              ),
            ),
          ),
          ..._buildExternalLabels(),
        ],
      ),
    );
  }

  PieChartSectionData _pieChartSection(int value, int total, Color color) {
    return PieChartSectionData(
      value: value.toDouble(),
      color: color,
      radius: 20,
      showTitle: false,
    );
  }

  List<Widget> _buildExternalLabels() {
    final total = taskStatus?.total ?? 0;
    final sections = [
      {
        'label': 'Completed',
        'value': taskStatus?.completed ?? 0,
        'color': const Color(0xFF6CD292)
      },
      {
        'label': 'Pending',
        'value': taskStatus?.pending ?? 0,
        'color': const Color(0xFFeab309)
      },
      {
        'label': 'Expired',
        'value': taskStatus?.expired ?? 0,
        'color': const Color(0xFFef4747)
      },
      {
        'label': 'Due',
        'value': taskStatus?.due ?? 0,
        'color': const Color(0xFFf97316)
      },
    ];

    final positions = [
      Alignment.topRight,
      Alignment.bottomRight,
      Alignment.bottomLeft,
      Alignment.topLeft,
    ];

    return List.generate(sections.length, (i) {
      final s = sections[i];
      final value = s['value'] as int;
      final color = s['color'] as Color;
      final percent = total == 0 ? 0 : (value / total * 100).toStringAsFixed(0);

      return Align(
        alignment: positions[i],
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
              Text(
                "$percent%",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppTheme.fontName,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  static Widget _statusBox(String label, String value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
      child: Center(
        child: Text("$label\n$value",
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontName)),
      ),
    );
  }

  Widget _buildOngoingTasksHeader(
      BuildContext context, List<UserAllTask> tasks, String userName) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Ongoing Tasks",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.fontName)),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    UserAllTaskListPage(tasks: tasks, userName: userName),
              ),
            );
          },
          child: const Row(
            children: [
              Text("View All Task",
                  style: TextStyle(
                      color: Colors.black, fontFamily: AppTheme.fontName)),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOngoingTasksList(
      List<UserAllTask> tasks, String userName, BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(child: Text("No tasks available"));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        String status;
        Color statusColor;

        if (task.endDate != null) {
          status = "Completed";
          statusColor = Colors.green;
        } else if (task.dueDate!.isBefore(DateTime.now())) {
          status = "Expired";
          statusColor = Colors.red;
        } else {
          status = "Pending";
          statusColor = Colors.blue;
        }

        return _buildTaskCard(
          context: context,
          id: task.taskID,
          title: task.taskName,
          dueDate: task.dueDate.toString().split(' ')[0],
          targetDate: task.targetDate.toString().split(' ')[0],
          status: status,
          color: statusColor,
          onTap: () {
            if (status == 'Pending') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      UserTaskDetailsPage(task: task, userName: userName),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UserCompletedTaskDetailsPage(
                      task: task, userName: userName),
                ),
              );
            }
          },
        );
      },
    );
  }

  Widget _buildTaskCard({
    required BuildContext context,
    required int id,
    required String title,
    required String dueDate,
    required String targetDate,
    required String status,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and status row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          fontFamily: AppTheme.fontName),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                              color: color,
                              fontSize: 12,
                              fontFamily: AppTheme.fontName),
                        ),
                      ),
                      if (status == "Pending") ...[
                        const SizedBox(width: 4),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert,
                              color: Colors.black54),
                          onSelected: (value) {
                            if (value == 'reschedule') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => Reschedule(
                                    userId: userId!,
                                    taskId: id.toString(),
                                  ),
                                ),
                              );
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem<String>(
                              value: 'reschedule',
                              child: Text("Reschedule"),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Divider(thickness: 1, color: Colors.grey),
              const SizedBox(height: 8),
              Text(
                "Due Date   : $dueDate",
                style: TextStyle(
                    color: Colors.grey[700], fontFamily: AppTheme.fontName),
              ),
              Text(
                "Target Date : $targetDate",
                style: TextStyle(
                    color: Colors.grey[700], fontFamily: AppTheme.fontName),
              ),

              // Updated Reschedule Status - API se exact Approved / Rejected
              Builder(
                builder: (_) {
                  final rescheduleData = rescheduleStatuses[id];

                  String statusText = "Pending";
                  Color statusColor = Colors.orange;

                  if (rescheduleData != null) {
                    switch (rescheduleData.status.toLowerCase()) {
                      case "approved":
                        statusText = "Approved";
                        statusColor = Colors.green;
                        break;
                      case "rejected":
                        statusText = "Rejected";
                        statusColor = Colors.red;
                        break;
                      default:
                        statusText = "Pending";
                        statusColor = Colors.orange;
                        break;
                    }
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Reschedule Status : $statusText",
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppTheme.fontName,
                        ),
                      ),
                      if (rescheduleData != null) ...[
                        Text(
                          "Remark : ${rescheduleData.remarks}",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontFamily: AppTheme.fontName,
                          ),
                        ),
                        Text(
                          "Request Date : ${DateFormat('yyyy-MM-dd').format(
                            rescheduleData.requestDateTime ?? DateTime.now(),
                          )}",
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontFamily: AppTheme.fontName,
                          ),
                        ),
                      ]
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
