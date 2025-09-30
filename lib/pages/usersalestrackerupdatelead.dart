// import 'package:digicode/workFlow/usersalestrackerupdateworkflow.dart';
// import 'package:flutter/material.dart';
// import 'package:digicode/models/userdetailedsalestracker.dart';

// class Usersalestrackerupdatelead extends StatefulWidget {
//   final int leadID;
//   const Usersalestrackerupdatelead({super.key, required this.leadID});

//   @override
//   State<Usersalestrackerupdatelead> createState() =>
//       _UsersalestrackerupdateleadState();
// }
// class _UsersalestrackerupdateleadState
//     extends State<Usersalestrackerupdatelead> {
//   final _formKey = GlobalKey<FormState>();
//   final _orgNameController = TextEditingController();
//   final _valueController = TextEditingController();
//   final _descriptionController = TextEditingController();
//   final _typeController = TextEditingController();

//   String? _selectedStage = 'Proposal';
//   bool isLoading = false;

//   final List<String> _stageOptions = [
//     'Closure',
//     'Proposal',
//     'Negotiation',
//     'Prospect'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _fetchLeadDetails();
//   }

//   Future<void> _fetchLeadDetails() async {
//     try {
//       List<Userdetailedsalestracker> leads =
//           await Usersalestrackerupdateworkflow.fetchLeadById(widget.leadID);

//       if (leads.isNotEmpty) {
//         final lead = leads.first;

//         setState(() {
//           _orgNameController.text = lead.organizationName;
//           _valueController.text = (lead.amount ?? 0).toStringAsFixed(2);
//           _descriptionController.text = lead.description?.trim() ?? '';

//           _typeController.text = lead.type ?? '';
//           _selectedStage = _stageOptions.contains(lead.stage)
//               ? lead.stage
//               : _stageOptions.first;
//         });
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error fetching lead data: $e")),
//       );
//     }
//   }

//   Future<void> _submitForm() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => isLoading = true);

//     final payload = {
//       "leadID": widget.leadID,
//       "organizationName": _orgNameController.text.trim(),
//       "stage": _selectedStage ?? '',
//       "description": _descriptionController.text.trim(),
//       "amount": _valueController.text.trim(),
//       "type": _selectedStage == 'Closed' ? _typeController.text.trim() : ''
//     };

//     final success = await Usersalestrackerupdateworkflow.addLeadValue(payload);

//     setState(() => isLoading = false);

//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Lead updated successfully!")),
//       );
//       Navigator.pop(context, true);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Failed to update lead.")),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _orgNameController.dispose();
//     _valueController.dispose();
//     _descriptionController.dispose();
//     _typeController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Update Lead"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               _customInput(
//                 _orgNameController,
//                 "Organization Name",
//                 isRequired: true,
//                 readOnly: true,
//               ),
//               _dropdownField(
//                 "Stage",
//                 _stageOptions,
//                 _selectedStage,
//                 (value) => setState(() => _selectedStage = value),
//               ),
//               _customInput(
//                 _valueController,
//                 "Amount",
//                 isRequired: true,
//                 keyboardType: TextInputType.number,
//               ),
//               _customInput(
//                 _descriptionController,
//                 "Description",
//                 isMultiline: true,
//               ),
//               if (_selectedStage == 'Closed')
//                 _customInput(
//                   _typeController,
//                   "Type (only for Closure)",
//                   isRequired: true,
//                 ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: isLoading ? null : _submitForm,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFF2563EB),
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: isLoading
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text(
//                           "SUBMIT LEAD",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _customInput(
//     TextEditingController controller,
//     String hint, {
//     bool isRequired = false,
//     bool isMultiline = false,
//     TextInputType keyboardType = TextInputType.text,
//     bool readOnly = false,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       decoration: BoxDecoration(
//         color: readOnly ? const Color(0xFFEDEDED) : const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         readOnly: readOnly,
//         maxLines: isMultiline ? 4 : 1,
//         validator: isRequired
//             ? (value) =>
//                 (value == null || value.trim().isEmpty) ? "This field is required" : null
//             : null,
//         decoration: InputDecoration(
//           hintText: hint,
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         ),
//       ),
//     );
//   }

//   Widget _dropdownField(
//     String label,
//     List<String> items,
//     String? selectedValue,
//     ValueChanged<String?> onChanged,
//   ) {
//     final uniqueItems = items.toSet().toList();
//     final validSelectedValue = uniqueItems.contains(selectedValue) ? selectedValue : null;

//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: DropdownButtonFormField<String>(
//         value: validSelectedValue,
//         decoration: const InputDecoration(
//           labelText: "Stage",
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//         ),
//         items: uniqueItems
//             .map((item) => DropdownMenuItem<String>(
//                   value: item,
//                   child: Text(item),
//                 ))
//             .toList(),
//         onChanged: onChanged,
//         validator: (value) =>
//             value == null || value.isEmpty ? "Please select a stage" : null,
//         dropdownColor: Colors.white,
//       ),
//     );
//   }
// }
