// import 'package:digicode/models/userdetailedsalestracker.dart';
// import 'package:digicode/pages/usersalestrackerdetailed.dart';
// import 'package:digicode/pages/usersalestrackerupdatelead.dart';
// import 'package:digicode/workFlow/usersalestrackerworkflow.dart';
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:digicode/models/usersalestrackermodel.dart';
// import 'package:intl/intl.dart';

// class Usersalestracker extends StatefulWidget {
//   const Usersalestracker({super.key});

//   @override
//   State<Usersalestracker> createState() => _UsersalestrackerState();
// }

// class _UsersalestrackerState extends State<Usersalestracker> {
//   List<Lead> leads = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchSalesData();
//   }

//   Future<void> fetchSalesData() async {
//     var apiService = Usersalestrackerworkflow();
//     var result = await apiService.callDepartmentAPI();
//     setState(() {
//       leads = result;
//       isLoading = false;
//     });
//   }

//   List<String> getDefinedStages() =>
//       ['Closure', 'Prospect', 'Proposal', 'Negotiation'];

//   List<PieChartSectionData> getChartSections() {
//     final stages = getDefinedStages();
//     final colors = [Colors.green, Colors.red, Colors.orange, Colors.yellow];

//     final Map<String, int> stageCounts = {
//       for (var stage in stages)
//         stage: leads.where((e) => e.stage == stage).length
//     };

//     int total = stageCounts.values.fold(0, (sum, count) => sum + count);

//     return List.generate(stages.length, (index) {
//       final count = stageCounts[stages[index]] ?? 0;
//       final percentage =
//           total > 0 ? (count / total * 100).toStringAsFixed(1) : '0.0';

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
//                   _statusBox("Closure",
//                       leads.where((e) => e.stage == "Closure").length.toString(), Colors.green),
//                   _statusBox("Negotiation",
//                       leads.where((e) => e.stage == "Negotiation").length.toString(), Colors.yellow),
//                   _statusBox("Proposal",
//                       leads.where((e) => e.stage == "Proposal").length.toString(), Colors.orange),
//                   _statusBox("Prospect",
//                       leads.where((e) => e.stage == "Prospect").length.toString(), Colors.red),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildLeadCard(Lead lead) {
//     final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
//     final dateTimeFormat = DateFormat('dd MMM yyyy, hh:mm a');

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
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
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
//                     Text('date: ${dateTimeFormat.format(lead.createdAt)}', overflow: TextOverflow.ellipsis,
//                     maxLines: 1,),
//                     // Optional:
//                     // Text('Amount: ${formatter.format(lead.amount ?? 0)}'),
//                     // Text('Type: ${lead.type ?? "-"}'),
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
//                             builder: (context) => Usersalestrackerupdatelead(
//                               leadID: lead.leadID,
//                             ),
//                           ),
//                         );
//                         if (result != null && result == true) {
//                           fetchSalesData();
//                         }
//                       } else if (value == 'Detail') {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => usersalestrackerdetailed(
//                               leadID: lead.leadID.toString(),
//                             ),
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
//                   const Text('Sales Team',
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 12),
//                   ...leads.map(buildLeadCard),
//                 ],
//               ),
//             ),
//     );
//   }
// }
