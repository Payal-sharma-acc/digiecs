import 'dart:convert';
import 'package:digicode/pages/todolist.dart';
import 'package:digicode/pages/SalesDashboardPage.dart';
import 'package:digicode/pages/user_list.dart';
import 'package:digicode/workFlow/DepartmentWiseUser.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:digicode/models/task_status_model.dart';
import 'package:digicode/models/login_api.dart';
import 'package:fl_chart/fl_chart.dart';

import '../main.dart';
import '../utils/CustomDrawer.dart';
import '../utils/Utils.dart';
import '../workFlow/DashboardWorkflow.dart';
import 'admin_my_task.dart';
import 'admin_todolist.dart';
import 'app_theme.dart';
import 'ongoing_task.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with RouteAware {
  final GlobalKey<OngoingTasksState> ongoingTasksKey =
      GlobalKey<OngoingTasksState>();
  int _selectedIndex = 0;
  TaskStatus? taskStatus;
  String? userId;
  String? userName;
  bool isLoading = false; // To manage loading state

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
    // Called when returning to this page
    _fetchUserAndDashboardData();
    ongoingTasksKey.currentState?.refresh(); // 🔄 Refresh OngoingTasks
  }

  @override
  void initState() {
    super.initState();
    _fetchUserAndDashboardData();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Handle tab navigation
    switch (index) {
      case 0:
        // Already on Home
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const AdminToDoListPage(), // Replace with actual To-Do Page
          ),
        );
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AdminMyTaskPage(),
          ),
        );
        break;
      case 3:
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const UserListScreen(fromPage: "HOME")));
        break;
         case 4:
        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //        builder: (context) => const SalesDashboardPage(),
        //   ),);
        break;
      case 5:
        // Replace with your Department page
        /* Navigator.push(
            context, MaterialPageRoute(builder: (_) => const DepartmentPage()));*/
        break;
    }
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
          _fetchDepartmentwiseUser();
        });
      }
    }
  }

  Future<void> _fetchDepartmentwiseUser() async {
    setState(() {
      isLoading = true;
    });

    DepartmentwiseuserWorkflow departmentwiseuserWorkflow =
        DepartmentwiseuserWorkflow();
    var response =
        await departmentwiseuserWorkflow.callDepartmentWiseUserAPI(userId);

    setState(() {
      isLoading = false;
    });

    print("DepartmentwiseuserWorkflow");
    await Utils.saveDepartmentUserData(response); // Save  info
    print("DepartmentwiseuserWorkflowSaved");
    print(response.first.name);

    // Navigate to home screen or dashboard
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const CustomDrawer(),
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
         
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "To-Do List"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "My Task"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Users"),
            //  BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_rounded), label: "Sales Tracker"),
          // BottomNavigationBarItem(
          //     icon: Icon(Icons.business), label: "Department"),
        ],
         selectedLabelStyle: TextStyle(fontSize: 8), // Change font size here
        unselectedLabelStyle: TextStyle(fontSize: 8),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 30),
                    Text(
                      DateFormat('EEEE, dd MMM')
                          .format(DateTime.now())
                          .toUpperCase(),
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
                          fontFamily: 'Jost'),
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
                    onTap: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.transparent,
                      child: ClipOval(
                        child: Image.asset(
                          'lib/images/profile_user.png',
                          fit: BoxFit.cover,
                          width: 80, // 2 * radius
                          height: 80,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Task Statistics
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPieChart(),

                      // White Vertical Line
                      Container(
                        width: 1,
                        height: 100,
                        color: Colors.white,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _statusBox(
                              "Completed",
                              taskStatus?.completed.toString() ?? "0",
                              const Color(0xFF6CD292)),
                          const SizedBox(height: 2),
                          _statusBox(
                              "Pending",
                              taskStatus?.pending.toString() ?? "0",
                              const Color(0xFFeab309)),
                          const SizedBox(height: 2),
                          _statusBox(
                              "Expired",
                              taskStatus?.expired.toString() ?? "0",
                              const Color(0xFFef4747)),
                          const SizedBox(height: 2),
                          _statusBox("DUE", taskStatus?.due.toString() ?? "0",
                              const Color(0xFFf97316)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => const ToDoListPage()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: const Color(0xFF4B6EF6),
                  shadowColor: Colors.transparent,
                  side: const BorderSide(color: Color(0xFF4B6EF6), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "View All Department Task",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: AppTheme.fontName,
                        color: Color(0xFF4B6EF6),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward,
                        size: 18, color: Color(0xFF4B6EF6)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            OngoingTasks(key: ongoingTasksKey),
          ],
        ),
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
              // Set to true to enable section badge widgets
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
                      fontFamily: AppTheme.fontName,
                    ),
                  ),
                  const Text(
                    "Total task",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: AppTheme.fontName,
                    ),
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

  // Status Box Widget
  static Widget _statusBox(String label, String value, Color color) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 1),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          "$label\n$value",
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              fontFamily: AppTheme.fontName),
        ),
      ),
    );
  }
}
