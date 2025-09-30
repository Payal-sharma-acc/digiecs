// import 'dart:convert';
// import 'package:digicode/utils/Utils.dart';
// import 'package:digicode/workFlow/GetUsers.dart';
// import 'package:flutter/material.dart';
// import 'package:digicode/workFlow/Salestrackeraddleadworkflow.dart';
// import 'package:digicode/models/user_model.dart';

// class salestrackeraddlead extends StatefulWidget {
//   const salestrackeraddlead({super.key});

//   @override
//   State<salestrackeraddlead> createState() => _salestrackeraddleadState();
// }

// class _salestrackeraddleadState extends State<salestrackeraddlead> {
//   final _formKey = GlobalKey<FormState>();
//   final _orgNameController = TextEditingController();
//   final _contactPersonController = TextEditingController();
//   final _designationController = TextEditingController();
//   final _mobileNumberController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _websiteController = TextEditingController();
//   final _addressController = TextEditingController();

//   String? _assignTo;
//   bool isLoading = false;

//   late Future<List<User>> _usersFuture;

//   @override
//   void initState() {
//     super.initState();
//     _loadUsers();
//   }

//   void _loadUsers() async {
//     final loginData = await Utils.getSavedLoginData();
//     if (loginData == null) {
//       print("No userID found. Returning empty list.");
//       setState(() {
//         _usersFuture = Future.value([]);
//       });
//       return;
//     }

//     String userID = loginData.user.userID;
//     setState(() {
//       _usersFuture = GetUsersWorkflow().getUsers(userID);
//     });
//   }

//   @override
//   void dispose() {
//     _orgNameController.dispose();
//     _contactPersonController.dispose();
//     _designationController.dispose();
//     _mobileNumberController.dispose();
//     _emailController.dispose();
//     _websiteController.dispose();
//     _addressController.dispose();
//     super.dispose();
//   }

//   void _submitForm() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => isLoading = true);

//       final bool isSaved =
//           await Salestrackeraddleadworkflow().callDepartmentAPI(
//         leadID: 0,
//         contactPerson: _contactPersonController.text.trim(),
//         designation: _designationController.text.trim(),
//         mobileNumber: _mobileNumberController.text.trim(),
//         stage: "Lead",
//         assignTo: _assignTo!,
//         organizationName: _orgNameController.text.trim(),
//         websiteURL: _websiteController.text.trim(),
//         address: _addressController.text.trim(),
//         emailID: _emailController.text.trim(),
//       );

//       setState(() => isLoading = false);

//       if (isSaved) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Lead saved successfully!")),
//         );
//         Navigator.pop(context, true);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               content: Text("Failed to save lead. Please try again.")),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text("Add Lead"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 _customInput(_orgNameController, "Organization Name"),
//                 _customInput(_contactPersonController, "Contact Person"),
//                 _customInput(_designationController, "Designation"),
//                 _customInput(_mobileNumberController, "Mobile Number*",
//                     isRequired: true, keyboardType: TextInputType.phone),
//                 _customInput(_emailController, "Email ID*",
//                     isRequired: true, keyboardType: TextInputType.emailAddress),
//                 _customInput(_websiteController, "Website URL"),
//                 _customInput(_addressController, "Address"),
//                 const SizedBox(height: 10),
//                 FutureBuilder<List<User>>(
//                   future: _usersFuture,
//                   builder: (context, snapshot) {
//                     if (snapshot.connectionState == ConnectionState.waiting) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//                     if (snapshot.hasError) {
//                       return const Text("Error loading users");
//                     }

//                     final users = snapshot.data ?? [];

//                     if (users.isEmpty) {
//                       return const Text("No users available to assign");
//                     }

//                     return Container(
//                       margin: const EdgeInsets.symmetric(vertical: 8),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFF5F5F5),
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                       child: DropdownButtonFormField<String>(
//                         value: _assignTo,
//                         decoration: const InputDecoration(
//                           hintText: "Assign to Sales Manager",
//                           border: InputBorder.none,
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 20, vertical: 16),
//                         ),
//                         items: users
//                             .map((user) => DropdownMenuItem<String>(
//                                   value: user.userID,
//                                   child: Text(user.name),
//                                 ))
//                             .toList(),
//                         onChanged: (value) => setState(() => _assignTo = value),
//                         validator: (value) => value == null
//                             ? "Please select a Sales Manager"
//                             : null,
//                         dropdownColor: Colors.white,
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: isLoading ? null : _submitForm,
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF2563EB),
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                     ),
//                     child: isLoading
//                         ? const CircularProgressIndicator(color: Colors.white)
//                         : const Text(
//                             "Submit Lead",
//                             style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _customInput(
//     TextEditingController controller,
//     String hint, {
//     bool isRequired = false,
//     TextInputType keyboardType = TextInputType.text,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(30),
//       ),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         validator: isRequired
//             ? (value) => (value == null || value.isEmpty)
//                 ? "This field is required"
//                 : null
//             : null,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         ),
//       ),
//     );
//   }
// }
