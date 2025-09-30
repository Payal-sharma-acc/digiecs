import 'package:digicode/models/request/adduserrequest/add_user_request.dart';
import 'package:digicode/workFlow/AdminAddUserWorkflow.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/role.dart';
import '../models/department_model.dart';
import '../workFlow/RolesWorkflow.dart';
import '../workFlow/Departmentworkflow.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class AddUserScreen extends StatefulWidget {
  const AddUserScreen({super.key});

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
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

  List<Role> allRoles = [];
  List<Department> departmentList = [];
  Future<bool> _hasInternetConnection() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  @override
  void initState() {
    super.initState();
    fetchDepartments();
    fetchRoles();
  }

  void fetchDepartments() {
    Departmentworkflow().getDepartment().then((list) {
      setState(() {
        departmentList = list;
      });
    });
  }

  void fetchRoles() async {
    RolesWorkflow rolesWorkflow = RolesWorkflow();
    final response = await rolesWorkflow.getRoles();
    setState(() {
      allRoles = response.roles;
    });
  }

  Future<void> addUser() async {
    setState(() => isLoading = true);
    if (!await _hasInternetConnection()) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("No internet connection. Please try again.")),
      );
      return;
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+\$');

    if (_empIdController.text.isEmpty ||
        _fullNameController.text.isEmpty ||
        _contactController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _selectedDesignation == null ||
        selectedDepartmentIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please fill all fields.")));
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
      salesTracking: _isSalesManager,
    );

    AdminAddUserWorkflow addUserWorkflow = AdminAddUserWorkflow();
    var response = await addUserWorkflow.performAddTaskApi(addUserRequest);
    setState(() => isLoading = false);

    if (response != null) {
      if (response.message?.toLowerCase().contains("email already exists") ==
          true) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content:
                Text("Email already exists. Please use a different one.")));
      } else {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("User added successfully!")));
      }
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Failed to add user.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                        'Add User',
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
                      _buildInputField(_contactController, 'Contact No.',
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          maxLength: 10,
                          keyboardType: TextInputType.number),
                      _buildInputField(_emailController, 'Email'),
                      _buildInputField(_addressController, 'Address',
                          maxLines: 2),
                      _buildDepartmentDropdownDialog(),
                      _buildDesignationDropdownDialog(),
                      _buildInputField(_passwordController, 'Create Password'),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Checkbox(
                            value: _isHOD,
                            onChanged: (val) => setState(() => _isHOD = val!),
                          ),
                          const Text('HOD'),
                        ],
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      // Row(
                      //   children: [
                      //     Checkbox(
                      //       value: _isSalesManager,
                      //       onChanged: (val) =>
                      //           setState(() => _isSalesManager = val!),
                      //     ),
                      //     const Text('Sales tracker'),
                      //   ],
                      // ),
                      const SizedBox(height: 10),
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
                          onPressed: isLoading ? null : addUser,
                          child: const Text('Save',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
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
          String? tempSelectedDesignation = _selectedDesignation;

          final String? selected = await showDialog<String>(
            context: context,
            builder: (context) => StatefulBuilder(
              builder: (context, setStateDialog) => AlertDialog(
                title: const Text("Select Designation"),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: allRoles
                        .map((role) => RadioListTile<String>(
                              title: Text(role.roleName),
                              value: role.roleName,
                              groupValue: tempSelectedDesignation,
                              onChanged: (val) {
                                setStateDialog(
                                    () => tempSelectedDesignation = val);
                              },
                            ))
                        .toList(),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context, tempSelectedDesignation);
                    },
                    child: const Text("Done"),
                  )
                ],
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
          final List<String> selected = await showDialog(
                context: context,
                builder: (context) => StatefulBuilder(
                  builder: (context, setStateDialog) => AlertDialog(
                    title: const Text("Select Departments"),
                    content: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: departmentList.map((dept) {
                          bool selected = selectedDepartmentIds
                              .contains(dept.deptID.toString());
                          return CheckboxListTile(
                            title: Text(dept.deptName),
                            value: selected,
                            onChanged: (val) {
                              setStateDialog(() {
                                if (val == true) {
                                  selectedDepartmentIds
                                      .add(dept.deptID.toString());
                                } else {
                                  selectedDepartmentIds
                                      .remove(dept.deptID.toString());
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
                            Navigator.of(context).pop(selectedDepartmentIds),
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
