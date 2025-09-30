import 'package:digicode/models/request/adduserrequest/add_user_request.dart';
import 'package:digicode/workFlow/AdminAddUserWorkflow.dart';
import 'package:digicode/workFlow/AdminUpdateUserWorkflow.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/role.dart';
import '../models/department_model.dart';
import '../workFlow/RolesWorkflow.dart';
import '../workFlow/Departmentworkflow.dart';
import 'home.dart';

class UpdateUserScreen extends StatefulWidget {
  final String userId;
  final String userName;
  final String email;
  final String contact;
  final String address;
  final String designation;
  final List<String> departments;
  final String fromPage;

  const UpdateUserScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.email,
    required this.contact,
    required this.address,
    required this.designation,
    required this.departments,
    required this.fromPage,
  });

  @override
  State<UpdateUserScreen> createState() => _UpdateUserScreenState();
}

class _UpdateUserScreenState extends State<UpdateUserScreen> {
  final _empIdController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _selectedDesignation;
  List<String> selectedDepartmentIds = [];
  bool _isSalesManager = false;
  bool _isHOD = false;
  bool isLoading = false;
  bool _dataLoaded = false;

  List<Role> allRoles = [];
  List<Department> departmentList = [];

  @override
  void initState() {
    super.initState();
    _prefillForm();
    fetchDepartments();
    fetchRoles();
  }

  void _prefillForm() {
    _empIdController.text = widget.userId;
    _fullNameController.text = widget.userName;
    _emailController.text = widget.email;
    _contactController.text = widget.contact;
    _addressController.text = widget.address;
    _selectedDesignation = widget.designation;
  }

  void fetchDepartments() async {
    final list = await Departmentworkflow().getDepartment();
    departmentList = list;
    selectedDepartmentIds = departmentList
        .where((dept) => widget.departments.contains(dept.deptName))
        .map((dept) => dept.deptID.toString())
        .toList();
    _checkIfDataReady();
  }

  void fetchRoles() async {
    final response = await RolesWorkflow().getRoles();
    allRoles = response.roles;
    _checkIfDataReady();
  }

  void _checkIfDataReady() {
    if (departmentList.isNotEmpty && allRoles.isNotEmpty) {
      setState(() => _dataLoaded = true);
    }
  }

  Future<void> updateUser() async {
    setState(() => isLoading = true);

    if (_empIdController.text.isEmpty ||
        _fullNameController.text.isEmpty ||
        _contactController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _selectedDesignation == null ||
        selectedDepartmentIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields.")),
      );
      setState(() => isLoading = false);
      return;
    }

    final roleID =
        allRoles.firstWhere((r) => r.roleName == _selectedDesignation).roleID;

    AddUserRequest addUserRequest = AddUserRequest(
      userID: _empIdController.text,
      name: _fullNameController.text,
      email: _emailController.text,
      phone: _contactController.text,
      password: _passwordController.text,
      roleID: roleID,
      address: _addressController.text,
      deptHead: _isHOD,
      departments: selectedDepartmentIds,
      salesTracking: _isSalesManager, // 👈 Pass the opposite value
    );

    var response =
        await AdminUpdateUserWorkflow().performUpdateUserApi(addUserRequest);
    setState(() => isLoading = false);

    if (response != null) {
      Navigator.pop(context, true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User updated successfully!")),
      );
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomePage()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to update user.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _dataLoaded
          ? _buildForm()
          : const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildForm() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFA7F3D0),
            Color(0xFFA7F3D0),
            Color(0xFF59eb90),
            Color(0xFF10B981)
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.green),
                  onPressed: () => Navigator.pop(context),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      'Update User',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildInputField(_empIdController, 'Emp ID'),
                    _buildInputField(_fullNameController, 'Full Name'),
                    _buildInputField(
                      _contactController,
                      'Contact No.',
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      maxLength: 10,
                      keyboardType: TextInputType.number,
                    ),
                    _buildInputField(_emailController, 'Email'),
                    _buildInputField(_addressController, 'Address',
                        maxLines: 2),
                    _buildDepartmentDropdownDialog(),
                    _buildDesignationDropdownDialog(),
                    _buildInputField(_passwordController, 'Password'),
                    Row(
                      children: [
                        Checkbox(
                          value: _isHOD,
                          onChanged: (val) => setState(() => _isHOD = val!),
                        ),
                        const Text('HOD'),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row(
                        //   children: [
                        //     Checkbox(
                        //       value: _isSalesManager,
                        //       onChanged: (val) =>
                        //           setState(() => _isSalesManager = val!),
                        //     ),
                        //     const Text('Sales Tracker'),
                        //   ],
                        // ),
                        if (_isSalesManager)
                          Container(
                            margin: const EdgeInsets.only(top: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.green),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sales Tracker Module',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'This user will have access to sales leads, tasks, and follow-ups.',
                                  style: TextStyle(color: Colors.black87),
                                ),
                                Divider(),
                                Row(
                                  children: [
                                    Icon(Icons.leaderboard,
                                        color: Colors.green),
                                    SizedBox(width: 8),
                                    Text('Leads Dashboard Access'),
                                  ],
                                ),
                                SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.check_circle_outline,
                                        color: Colors.green),
                                    SizedBox(width: 8),
                                    Text('Follow-up & Task Tracking'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17a34c),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: isLoading ? null : updateUser,
                        child: const Text(
                          'Update',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(TextEditingController controller, String hint,
      {int maxLines = 1,
      List<TextInputFormatter>? inputFormatters,
      int? maxLength,
      TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        inputFormatters: inputFormatters,
        maxLength: maxLength,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildDesignationDropdownDialog() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: GestureDetector(
        onTap: () async {
          final String? selected = await showDialog<String>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Select Designation"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: allRoles
                      .map((role) => RadioListTile<String>(
                            title: Text(role.roleName),
                            value: role.roleName,
                            groupValue: _selectedDesignation,
                            onChanged: (val) => Navigator.pop(context, val),
                          ))
                      .toList(),
                ),
              ),
            ),
          );

          if (selected != null) {
            setState(() => _selectedDesignation = selected);
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: 'Select Designation',
            filled: true,
            fillColor: Colors.white,
            suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.black),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
          ),
          child: Text(
            _selectedDesignation ?? 'Select Designation',
            style: const TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget _buildDepartmentDropdownDialog() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: GestureDetector(
        onTap: () async {
          List<String> tempSelected = List.from(selectedDepartmentIds);

          final List<String> selected = await showDialog(
                context: context,
                builder: (context) => StatefulBuilder(
                  builder: (context, setStateDialog) => AlertDialog(
                    title: const Text("Select Departments"),
                    content: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: departmentList.map((dept) {
                          bool isSelected =
                              tempSelected.contains(dept.deptID.toString());
                          return CheckboxListTile(
                            title: Text(dept.deptName),
                            value: isSelected,
                            onChanged: (val) {
                              setStateDialog(() {
                                if (val == true) {
                                  tempSelected.add(dept.deptID.toString());
                                } else {
                                  tempSelected.remove(dept.deptID.toString());
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pop(tempSelected),
                        child: const Text("Done"),
                      )
                    ],
                  ),
                ),
              ) ??
              selectedDepartmentIds;

          setState(() => selectedDepartmentIds = selected);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            hintText: 'Select Departments',
            filled: true,
            fillColor: Colors.white,
            suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.black),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
          ),
          child: Text(
            selectedDepartmentIds.isEmpty
                ? 'Select Departments'
                : departmentList
                    .where((d) =>
                        selectedDepartmentIds.contains(d.deptID.toString()))
                    .map((d) => d.deptName)
                    .join(', '),
            style: const TextStyle(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
