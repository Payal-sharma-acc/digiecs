// import 'package:digicode/pages/UpdateLeadPage.dart';
// import 'package:digicode/pages/salestrackeraddlead.dart';
// import 'package:digicode/pages/detailsalestracker.dart';
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:digicode/models/SalesTracker.dart';
// import '../workFlow/SalesTrackerWorkflow.dart';

// class SalesDashboardPage extends StatefulWidget {
//   const SalesDashboardPage({super.key});

//   @override
//   State<SalesDashboardPage> createState() => _SalesDashboardPageState();
// }

// class _SalesDashboardPageState extends State<SalesDashboardPage> {
//   List<Lead> leads = [];
//   bool isLoading = true;
//   String? userID = '';
//   String _sortOrder = 'all';
//   String? selectedUser;
//   String? selectedStage;

//   @override
//   void initState() {
//     super.initState();
//     fetchSalesData();
//   }

//   Future<void> fetchSalesData() async {
//     String userID = this.userID ?? "defaultFallbackUserID";
//     var apiService = Salestrackerworkflow();
//     var result = await apiService.callDepartmentAPI(userID);

//     setState(() {
//       leads = result;
//       isLoading = false;
//     });
//   }

//   Set<String> getUniqueUsers() => leads.map((e) => e.assignTo).toSet();
//   List<String> getDefinedStages() => ['Closure', 'Prospect', 'Proposal', 'Negotiation'];

//   List<Lead> get filteredLeads {
//     List<Lead> filtered = leads.where((lead) {
//       final userMatch = selectedUser == null || lead.assignTo == selectedUser;
//       final stageMatch = selectedStage == null || lead.stage == selectedStage;
//       return userMatch && stageMatch;
//     }).toList();

//     if (_sortOrder == 'az') {
//       filtered.sort((a, b) {
//         double aVal = double.tryParse(a.amount.toString()) ?? double.infinity;
//         double bVal = double.tryParse(b.amount.toString()) ?? double.infinity;
//         return aVal.compareTo(bVal);
//       });
//     } else if (_sortOrder == 'za') {
//       filtered.sort((a, b) {
//         double aVal = double.tryParse(a.amount.toString()) ?? double.negativeInfinity;
//         double bVal = double.tryParse(b.amount.toString()) ?? double.negativeInfinity;
//         return bVal.compareTo(aVal);
//       });
//     }

//     return filtered;
//   }

//   List<PieChartSectionData> getChartSections() {
//     final stages = getDefinedStages();
//     final colors = [Colors.green, Colors.red, Colors.orange, Colors.yellow];

//     final Map<String, int> stageCounts = {
//       for (var stage in stages) stage: leads.where((e) => e.stage == stage).length
//     };

//     int total = stageCounts.values.fold(0, (sum, count) => sum + count);

//     return List.generate(stages.length, (index) {
//       final count = stageCounts[stages[index]] ?? 0;
//       final percentage = total > 0 ? (count / total * 100).toStringAsFixed(1) : '0.0';

//       return PieChartSectionData(
//         value: count.toDouble(),
//         color: colors[index],
//         title: "$percentage%",
//         radius: 40,
//         titleStyle: const TextStyle(
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//           fontSize: 14,
//         ),
//       );
//     });
//   }

//   Widget _statusBox(String label, String value, Color color) {
//     return Row(
//       children: [
//         Container(width: 10, height: 10, color: color),
//         const SizedBox(width: 4),
//         Text("$label: $value", style: const TextStyle(color: Colors.white)),
//       ],
//     );
//   }

//   Widget _buildPieChartWithKPIs() {
//     return Container(
//       padding: const EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.black,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: AspectRatio(
//                   aspectRatio: 1.2,
//                   child: PieChart(
//                     PieChartData(
//                       sections: getChartSections(),
//                       centerSpaceRadius: 40,
//                       sectionsSpace: 4,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Container(width: 1, height: 100, color: Colors.white),
//               const SizedBox(width: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _statusBox("Closure", leads.where((e) => e.stage == "Closure").length.toString(), Colors.green),
//                   _statusBox("Negotiation", leads.where((e) => e.stage == "Negotiation").length.toString(), Colors.yellow),
//                   _statusBox("Proposal", leads.where((e) => e.stage == "Proposal").length.toString(), Colors.orange),
//                   _statusBox("Prospect", leads.where((e) => e.stage == "Prospect").length.toString(), Colors.red),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildLeadCard(Lead lead) {
//     return Card(
//       elevation: 5,
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Colors.white, Color(0xFFE3F2FD)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(15),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(width: 8),
//               CircleAvatar(
//                 child: Text(
//                   (lead.organizationName.isNotEmpty)
//                       ? lead.organizationName[0]
//                       : '?',
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(lead.organizationName,
//                         style: const TextStyle(
//                             fontSize: 16, fontWeight: FontWeight.bold)),
//                     Text('Contact Person: ${lead.contactPerson}'),
//                     Text('Designation: ${lead.designation}'),
//                     Text('Mobile: ${lead.mobileNumber}'),
//                     Text('Stage: ${lead.stage}'),
//                     Text('Assign To: ${lead.assignTo}'),
//                     Text('Website: ${lead.websiteURL}'),
//                     Text('Address: ${lead.address}'),
//                     Text('Amount: ${lead.amount}'),
//                     Text('Type: ${lead.type}'),
//                   ],
//                 ),
//               ),
//               Column(
//                 children: [
//                   PopupMenuButton<String>(
//                     onSelected: (value) async {
//                       if (value == 'Update') {
//                         final result = await Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => UpdateLeadPage(
//                               leadID: lead.leadID,
//                               contactPerson: lead.contactPerson,
//                               designation: lead.designation,
//                               mobileNumber: lead.mobileNumber,
//                               stage: lead.stage,
//                               assignTo: lead.assignTo,
//                               organizationName: lead.organizationName,
//                               websiteURL: lead.websiteURL,
//                               address: lead.address,
//                               emailID: lead.emailID,
//                               createdAt: lead.createdAt,
//                             ),
//                           ),
//                         );
//                         if (result != null && result['isUpdated'] == true) {
//                           fetchSalesData();
//                         }
//                       } else if (value == 'Detail') {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => Detailsalestracker(leadID: lead.leadID.toString()),
//                           ),
//                         );
//                       }
//                     },
//                     itemBuilder: (context) => const [
//                       PopupMenuItem(value: 'Update', child: Text('Update')),
//                       PopupMenuItem(value: 'Detail', child: Text('Detail')),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(width: 8),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sales Dashboard'),
//         actions: const [
//           Icon(Icons.notifications),
//           SizedBox(width: 8),
//           Icon(Icons.account_circle),
//           SizedBox(width: 8),
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildPieChartWithKPIs(),
//                   const SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text('Sales Team',
//                           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                       ElevatedButton(
//                         onPressed: () async {
//                           final result = await Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => const salestrackeraddlead(),
//                             ),
//                           );
//                           if (result != null) {
//                             fetchSalesData();
//                           }
//                         },
//                         child: const Text('Add Lead'),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: [
//                         DropdownButton<String>(
//                           value: _sortOrder,
//                           items: const [
//                             DropdownMenuItem(value: 'az', child: Text('ASC')),
//                             DropdownMenuItem(value: 'za', child: Text('DESC')),
//                             DropdownMenuItem(value: 'all', child: Text('All')),
//                           ],
//                           onChanged: (value) {
//                             if (value != null) {
//                               setState(() {
//                                 _sortOrder = value;
//                               });
//                             }
//                           },
//                         ),
//                         const SizedBox(width: 10),
//                         DropdownButton<String>(
//                           hint: const Text("Filter by User"),
//                           value: selectedUser,
//                           items: getUniqueUsers()
//                               .map((user) => DropdownMenuItem(value: user, child: Text(user ?? '')))
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedUser = value;
//                             });
//                           },
//                         ),
//                         const SizedBox(width: 10),
//                         DropdownButton<String>(
//                           hint: const Text("Filter by Stage"),
//                           value: selectedStage,
//                           items: getDefinedStages()
//                               .map((stage) => DropdownMenuItem(value: stage, child: Text(stage)))
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedStage = value;
//                             });
//                           },
//                         ),
//                         const SizedBox(width: 10),
//                         TextButton(
//                           onPressed: () {
//                             setState(() {
//                               selectedUser = null;
//                               selectedStage = null;
//                             });
//                           },
//                           child: const Text("Clear Filters"),
//                         ),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   ...filteredLeads.map(buildLeadCard),
//                 ],
//               ),
//             ),
//     );
//   }
// }
