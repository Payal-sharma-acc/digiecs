// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:digicode/pages/SalesDashboardPage.dart';
// import 'package:digicode/utils/Utils.dart';
// import 'package:digicode/workFlow/GetUsers.dart';
// import 'package:digicode/workFlow/updateuserworkflow.dart';
// import 'package:digicode/models/updateleadmodel.dart';
// import 'package:digicode/workFlow/RolesWorkflow.dart';
// import 'package:digicode/workFlow/Departmentworkflow.dart';
// import 'package:digicode/models/user_model.dart' as user_model;
// import '../models/role.dart';
// import '../models/department_model.dart';

// class UpdateLeadPage extends StatefulWidget {
//   final int leadID;
//   final String contactPerson;
//   final String designation;
//   final String mobileNumber;
//   final String stage;
//   final String assignTo;
//   final String organizationName;
//   final String websiteURL;
//   final String address;
//   final String emailID;
//   final DateTime createdAt;

//   const UpdateLeadPage({
//     super.key,
//     required this.leadID,
//     required this.contactPerson,
//     required this.designation,
//     required this.mobileNumber,
//     required this.stage,
//     required this.assignTo,
//     required this.organizationName,
//     required this.websiteURL,
//     required this.address,
//     required this.emailID,
//     required this.createdAt,
//   });

//   @override
//   State<UpdateLeadPage> createState() => _UpdateLeadPageState();
// }

// class _UpdateLeadPageState extends State<UpdateLeadPage> {
//   final _contactPerson = TextEditingController();
//   final _designation = TextEditingController();
//   final _mobileNumber = TextEditingController();
//   final _stage = TextEditingController();
//   final _organizationName = TextEditingController();
//   final _websiteURL = TextEditingController();
//   final _address = TextEditingController();
//   final _emailID = TextEditingController();

//   List<Role> allRoles = [];
//   List<Department> departmentList = [];
//   List<user_model.User> userList = [];

//   bool isLoading = true;
//   String? _assignTo;

//   @override
//   void initState() {
//     super.initState();
//     _assignTo = widget.assignTo.isNotEmpty ? widget.assignTo : null;
//     _prefillForm();
//     _loadInitialData();
//   }

//   void _prefillForm() {
//     _contactPerson.text = widget.contactPerson;
//     _designation.text = widget.designation;
//     _mobileNumber.text = widget.mobileNumber;
//     _stage.text = widget.stage;
//     _organizationName.text = widget.organizationName;
//     _websiteURL.text = widget.websiteURL;
//     _address.text = widget.address;
//     _emailID.text = widget.emailID;
//   }

//   Future<void> _loadInitialData() async {
//     // Load departments, roles, and users concurrently
//     await Future.wait([
//       _fetchDepartments(),
//       _fetchRoles(),
//       _fetchUsers(),
//     ]);

//     setState(() {
//       isLoading = false;
//     });
//   }

//   Future<void> _fetchDepartments() async {
//     departmentList = await Departmentworkflow().getDepartment();
//   }

//   Future<void> _fetchRoles() async {
//     final response = await RolesWorkflow().getRoles();
//     allRoles = response.roles;
//   }

//   Future<void> _fetchUsers() async {
//     final loginData = await Utils.getSavedLoginData();
//     if (loginData != null && loginData.user.userID != null) {
//       userList = await GetUsersWorkflow().getUsers(loginData.user.userID);

//       // Debug print for verification:
//       print('Fetched users count: ${userList.length}');
//       for (var u in userList) {
//         print('User: ${u.userID} - ${u.userName}');
//       }
//     }
//   }

//   Future<void> updateLead() async {
//     if (_contactPerson.text.isEmpty ||
//         _mobileNumber.text.isEmpty ||
//         _stage.text.isEmpty ||
//         _assignTo == null ||
//         _organizationName.text.isEmpty ||
//         _websiteURL.text.isEmpty ||
//         _address.text.isEmpty ||
//         _emailID.text.isEmpty ||
//         _designation.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please fill all fields.")),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     final updateRequest = Updateleadmodel(
//       leadID: widget.leadID,
//       contactPerson: _contactPerson.text,
//       designation: _designation.text,
//       mobileNumber: _mobileNumber.text,
//       stage: _stage.text,
//       assignTo: _assignTo!,
//       organizationName: _organizationName.text,
//       websiteURL: _websiteURL.text,
//       address: _address.text,
//       emailID: _emailID.text,
//     );

//     final response =
//         await Updateuserworkflow().performUpdateUserApi(updateRequest);
//     setState(() => isLoading = false);

//     if (response != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Lead updated successfully!")),
//       );
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const SalesDashboardPage()),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to update lead.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         IconButton(
//                           icon:
//                               const Icon(Icons.arrow_back, color: Colors.green),
//                           onPressed: () => Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => const SalesDashboardPage()),
//                           ),
//                         ),
//                         const Expanded(
//                           child: Center(
//                             child: Text(
//                               'Update Lead',
//                               style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.green),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     _buildInputField(_contactPerson, 'Contact Person'),
//                     _buildInputField(_mobileNumber, 'Mobile Number',
//                         inputFormatters: [
//                           FilteringTextInputFormatter.digitsOnly
//                         ],
//                         maxLength: 10),
//                     _buildInputField(_stage, 'Stage'),
//                     _buildAssignToDropdown(),
//                     _buildInputField(_organizationName, 'Organization Name'),
//                     _buildInputField(_websiteURL, 'Website URL'),
//                     _buildInputField(_address, 'Address', maxLines: 2),
//                     _buildInputField(_emailID, 'Email ID'),
//                     _buildInputField(_designation, 'Designation'),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: updateLead,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 40, vertical: 12),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20)),
//                       ),
//                       child: isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text('Update',
//                               style: TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold)),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }

//   Widget _buildInputField(TextEditingController controller, String label,
//       {int maxLines = 1,
//       List<TextInputFormatter>? inputFormatters,
//       int? maxLength}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextField(
//         controller: controller,
//         maxLines: maxLines,
//         inputFormatters: inputFormatters,
//         maxLength: maxLength,
//         decoration: InputDecoration(
//           hintText: label,
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(20),
//               borderSide: BorderSide.none),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//       ),
//     );
//   }

//   Widget _buildAssignToDropdown() {
//     if (userList.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.symmetric(vertical: 8),
//         child: Text('No users found for assignment'),
//       );
//     }

//     // If current _assignTo is not in userList, reset it to null
//     final validAssignTo =
//         userList.any((u) => u.userID == _assignTo) ? _assignTo : null;

//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: DropdownButtonFormField<String>(
//         value: validAssignTo,
//         hint: const Text('Select Assign To'),
//         onChanged: (value) {
//           setState(() {
//             _assignTo = value;
//           });
//         },
//         items: userList.map((user_model.User user) {
//           return DropdownMenuItem<String>(
//             value: user.userID,
//             child: Text(user.name),
//           );
//         }).toList(),
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(20),
//               borderSide: BorderSide.none),
//         ),
//       ),
//     );
//   }
// }
