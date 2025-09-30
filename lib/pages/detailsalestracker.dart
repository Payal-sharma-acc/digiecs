// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:digicode/models/detailsalestrackermodel.dart';
// import 'package:digicode/workFlow/detailworkflow.dart';

// class Detailsalestracker extends StatefulWidget {
//   final String leadID;

//   const Detailsalestracker({super.key, required this.leadID});

//   @override
//   State<Detailsalestracker> createState() => _DetailsalestrackerState();
// }

// class _DetailsalestrackerState extends State<Detailsalestracker> {
//   List<Lead> allLeads = [];
//   List<Lead> filteredLeads = [];
//   List<String> uniqueStages = [];

//   bool isLoading = true;
//   String selectedStage = 'Stage';
//   String sortOrder = 'Sort Value';

//   @override
//   void initState() {
//     super.initState();
//     fetchLeads();
//   }

//   Future<void> fetchLeads() async {
//     final workflow = Detailworkflow();
//     final fetchedLeads = await workflow.getLeadById(widget.leadID);
//     final leadIdInt = int.tryParse(widget.leadID);

//     if (leadIdInt != null) {
//       allLeads = fetchedLeads.where((lead) => lead.leadID == leadIdInt).toList();
//     } else {
//       allLeads = [];
//     }

//     uniqueStages = allLeads.map((lead) => lead.stage).toSet().toList();

//     setState(() {
//       filteredLeads = [...allLeads];
//       isLoading = false;
//     });
//   }

//   void applyFilters() {
//     List<Lead> result = [...allLeads];

//     if (selectedStage != 'Stage') {
//       result = result.where((lead) => lead.stage == selectedStage).toList();
//     }

//     if (sortOrder == 'asc') {
//       result.sort((a, b) => a.amount.compareTo(b.amount));
//     } else if (sortOrder == 'desc') {
//       result.sort((a, b) => b.amount.compareTo(a.amount));
//     }

//     setState(() {
//       filteredLeads = result;
//     });
//   }

//   void resetFilters() {
//     setState(() {
//       selectedStage = 'Stage';
//       sortOrder = 'Sort Value';
//       filteredLeads = [...allLeads];
//     });
//   }

//   Color getStageColor(String stage) {
//     switch (stage.toLowerCase()) {
//       case 'followup':
//         return Colors.blue;
//       case 'proposal':
//         return Colors.orange;
//       case 'closed':
//         return Colors.green;
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: const BackButton(),
//         title: const Text('Lead Details',style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.deepPurple,
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(70),
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
//             child: Row(
//               children: [
//                 // Sort Dropdown
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: DropdownButton<String>(
//                       value: sortOrder,
//                       isExpanded: true,
//                       underline: Container(),
//                       iconEnabledColor: Colors.deepPurple,
//                       items: const [
//                         DropdownMenuItem(value: 'Sort Value', child: Text('Sort Value')),
//                         DropdownMenuItem(value: 'asc', child: Text('ASC')),
//                         DropdownMenuItem(value: 'desc', child: Text('DESC')),
//                       ],
//                       onChanged: (value) {
//                         if (value != null) {
//                           setState(() {
//                             sortOrder = value;
//                             applyFilters();
//                           });
//                         }
//                       },
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),

//                 // Stage Dropdown
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: DropdownButton<String>(
//                       value: selectedStage,
//                       isExpanded: true,
//                       underline: Container(),
//                       iconEnabledColor: Colors.deepPurple,
//                       items: [
//                         const DropdownMenuItem(value: 'Stage', child: Text('Stage')),
//                         ...uniqueStages.map((stage) =>
//                             DropdownMenuItem(value: stage, child: Text(stage))),
//                       ],
//                       onChanged: (value) {
//                         if (value != null) {
//                           setState(() {
//                             selectedStage = value;
//                             applyFilters();
//                           });
//                         }
//                       },
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),

//                 // Reset Button
//                 ElevatedButton(
//                   onPressed: resetFilters,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   child: const Text("RESET", style: TextStyle(fontWeight: FontWeight.bold)),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : filteredLeads.isEmpty
//               ? const Center(child: Text('No data found for this lead.'))
//               : ListView.builder(
//                   padding: const EdgeInsets.all(8),
//                   itemCount: filteredLeads.length,
//                   itemBuilder: (context, index) {
//                     return _buildDataRow(index + 1, filteredLeads[index]);
//                   },
//                 ),
//     );
//   }

//   Widget _buildDataRow(int index, Lead lead) {
//     final formattedDate = DateFormat('MMM d, y').format(lead.createdAt);
//     final formattedValue = NumberFormat.currency(
//       locale: "en_IN",
//       symbol: "₹",
//       decimalDigits: 1,
//     ).format(lead.amount);
//     final stageColor = getStageColor(lead.stage);

//     return Card(
//       elevation: 5,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.white, Color(0xFFE3F2FD)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.all(Radius.circular(8)),
//         ),
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('#$index', style: const TextStyle(fontWeight: FontWeight.bold)),
//                 Text(formattedDate, style: const TextStyle(color: Colors.grey)),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               lead.organizationName,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               children: [
//                 const Text('Stage: ', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text(
//                   lead.stage.isNotEmpty
//                       ? lead.stage[0].toUpperCase() + lead.stage.substring(1)
//                       : '-',
//                   style: TextStyle(color: stageColor, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 6),
//             Row(
//               children: [
//                 const Text('Value (INR): ', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text(formattedValue),
//               ],
//             ),
//             const SizedBox(height: 8),
//             if (lead.description != null && lead.description!.isNotEmpty)
//               Padding(
//                 padding: const EdgeInsets.only(top: 4.0),
//                 child: Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Remark: ', style: TextStyle(fontWeight: FontWeight.bold)),
//                     Expanded(
//                       child: Text(
//                         lead.description!,
//                         style: const TextStyle(fontStyle: FontStyle.italic),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
