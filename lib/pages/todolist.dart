import 'package:digicode/pages/action.dart';
import 'package:digicode/pages/taskdetails.dart';
import 'package:digicode/pages/taskdetailsforupdate.dart';
import 'package:digicode/workFlow/AllTaskWorkflow.dart';
import 'package:digicode/workFlow/UserWorkflow.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/all_task.dart';
import '../models/department_model.dart';
import '../models/login_api.dart';
import '../models/userfetchmodel.dart';
import '../utils/Utils.dart';
import '../workFlow/DepartmentWorkflow.dart';
import 'app_theme.dart';

class ToDoListPage extends StatefulWidget {
  const ToDoListPage({super.key});

  @override
  _ToDoListPageState createState() => _ToDoListPageState();
}

class _ToDoListPageState extends State<ToDoListPage> {
  List<AllTask> tasks = [];
  String selectedFilter = "All";
  bool isLoading = false;
  final TextEditingController _searchController = TextEditingController();
  String searchQuery = '';
  late Future<List<Department>> departmentFuture;
  List<Department> departments = [];
  List<Userfetchmodel> users = [];
  String? selectedDepartment;
  String? selectedAssignBy;
  String? selectedAssignTo;
  String roleName = '';

  @override
  void initState() {
    super.initState();
    _fetchAllTasks();
    fetchDepartments();
    fetchUsers();
  }

  void fetchDepartments() {
    departmentFuture = Departmentworkflow().getDepartment();
    departmentFuture.then((deptList) {
      setState(() {
        departments = deptList;
      });
    });
  }

  Future<void> fetchUsers() async {
    try {
      UserWorkflow userWorkflow = UserWorkflow();
      List<Userfetchmodel> userList = await userWorkflow.getAllUsers();
      setState(() {
        users = userList;
      });
    } catch (e) {
      print("Error fetching users: $e");
    }
  }

  Future<void> _fetchAllTasks() async {
    setState(() => isLoading = true);

    LoginApi? userData = await Utils.getSavedLoginData();
    AllTaskWorkflow allTaskWorkflow = AllTaskWorkflow();
    var response = await allTaskWorkflow.callAllTaskAPI(userData?.user.userID);
    setState(() {
      isLoading = false;
      tasks = response;
      roleName = userData!.user.roleName;
    });
  }

  String _getTaskStatus(AllTask task) {
    DateTime now = DateTime.now();
    if (task.endDate != null) {
      return "Completed";
    } else if (task.targetDate != null && task.targetDate!.isBefore(now)) {
      return "Expired";
    }
    return "Pending";
  }

  List<AllTask> getFilteredTasks() {
    return tasks.where((task) {
      String taskStatus = _getTaskStatus(task);

      bool matchesStatus = selectedFilter == "All" ||
          (selectedFilter == "Completed" && taskStatus == "Completed") ||
          (selectedFilter == "Pending" && taskStatus == "Pending") ||
          (selectedFilter == "Expired" && taskStatus == "Expired");

      bool matchesSearch = searchQuery.isEmpty ||
          (task.taskName?.toLowerCase().contains(searchQuery.toLowerCase()) ??
              false) ||
          (task.name?.toLowerCase().contains(searchQuery.toLowerCase()) ??
              false) ||
          (task.userID?.toLowerCase().contains(searchQuery.toLowerCase()) ??
              false);

      bool matchesDepartment = selectedDepartment == null ||
          selectedDepartment == 'All' ||
          (task.departments?.isNotEmpty == true &&
              task.departments!.any((dept) =>
                  dept.toLowerCase() == selectedDepartment?.toLowerCase()));

      bool matchesAssignBy = selectedAssignBy == null ||
          selectedAssignBy == 'All' ||
          ((task.assignedBy ?? '').toLowerCase() ==
              (selectedAssignBy ?? '').toLowerCase());

      bool matchesAssignTo = selectedAssignTo == null ||
          selectedAssignTo == 'All' ||
          ((task.userID ?? '').toLowerCase() ==
              (selectedAssignTo ?? '').toLowerCase());

      return matchesStatus &&
          matchesSearch &&
          matchesDepartment &&
          matchesAssignBy &&
          matchesAssignTo;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tasks List")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search by task name, user name or user ID",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: DropdownButtonFormField<String>(
              value: selectedAssignBy,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: "Assign By",
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: 'All',
                  child: Text("All Users"),
                ),
                ...users.map((user) {
                  return DropdownMenuItem(
                    value: user.userID,
                    child: Text(user.name),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() {
                  selectedAssignBy = value;
                });
              },
            ),
          ),

          // 🔽 Assign To Dropdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: DropdownButtonFormField<String>(
              value: selectedAssignTo,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: "Assign To",
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: 'All',
                  child: Text("All Users"),
                ),
                ...users.map((user) {
                  return DropdownMenuItem(
                    value: user.userID,
                    child: Text(user.name),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() {
                  selectedAssignTo = value;
                });
              },
            ),
          ),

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
                : getFilteredTasks().isEmpty
                    ? const Center(
                        child: Text(
                          "No tasks found.",
                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: getFilteredTasks().length,
                        itemBuilder: (context, index) {
                          return _taskCard(getFilteredTasks()[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _filterTab(String title) {
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = title),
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
          style: TextStyle(
            color: selectedFilter == title ? Colors.white : Colors.black,
            fontFamily: AppTheme.fontName,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _taskCard(AllTask task) {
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Task Name: ${task.taskName ?? "Untitled"}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: AppTheme.fontName,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text("Department:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          task.departments?.isNotEmpty == true
                              ? task.departments!.join(", ")
                              : "-",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Assigned By:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          users
                              .firstWhere(
                                (u) => u.userID == task.assignedBy,
                                orElse: () => Userfetchmodel(
                                  userID: '',
                                  name: task.assignedBy ?? '',
                                  email: '',
                                  phone: '',
                                  roleName: '',
                                  address: '',
                                  deptHead: false,
                                  departments: [],
                                  salesTracking: false,
                                ),
                              )
                              .name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Assigned To:",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          users
                              .firstWhere(
                                (u) => u.userID == task.userID,
                                orElse: () => Userfetchmodel(
                                  userID: '',
                                  name: task.name ?? '',
                                  email: '',
                                  phone: '',
                                  roleName: '',
                                  address: '',
                                  deptHead: false,
                                  departments: [],
                                  salesTracking: false,
                                ),
                              )
                              .name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Start Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.createDate),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Target Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.targetDate),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Due Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.dueDate),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("End Date:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Text(_formatDate(task.endDate),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Status:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Text(status,
                          style: TextStyle(
                              fontSize: 12,
                              color: status == "Completed"
                                  ? Colors.green
                                  : status == "Expired"
                                      ? Colors.red
                                      : Colors.orange,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Row(
                    children: [
                      const Text("Remark:",
                          style: TextStyle(
                              color: Colors.black54,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(task.remark ?? "No remarks",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black54)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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

  Widget _buildTaskStatusIcon(String status) {
    if (status == "Completed") {
      return const Icon(Icons.check_circle, color: Colors.green, size: 24);
    } else if (status == "Expired") {
      return const Icon(Icons.error, color: Colors.red, size: 24);
    } else {
      return const Icon(Icons.access_time, color: Colors.orange, size: 24);
    }
  }

  Widget _buildPopupMenu(AllTask task) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        if (value == "Update") {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => TaskdetailsforupdatePage(task: task)),
          );
        } else if (value == "Details") {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => TaskDetailsPage(task: task)),
          );
        } else if (value == "Action") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => action()),
          );
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: "Update", child: Text("Update")),
        const PopupMenuItem(value: "Details", child: Text("Details")),
        const PopupMenuItem(value: "Action", child: Text("Action")),
      ],
      icon: const Icon(Icons.more_vert, color: Colors.black54),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "N/A";
    return DateFormat('dd/MM/yyyy hh:mm a').format(date);
  }
}
