// import 'package:digicode/workFlow/userdetailedsalestrackerworkflow.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:digicode/models/userdetailedsalestracker.dart';

// class usersalestrackerdetailed extends StatefulWidget {
//   final String leadID;
//   const usersalestrackerdetailed({super.key, required this.leadID});

//   @override
//   State<usersalestrackerdetailed> createState() => _usersalestrackerdetailedState();
// }

// class _usersalestrackerdetailedState extends State<usersalestrackerdetailed> {
//   List<Userdetailedsalestracker> allRecords = [];
//   bool isLoading = true;
//   String? selectedStage;
//   String? sortOption;

//   final List<String> stageOptions = ['Proposal', 'Negotiation', 'Closure', 'Prospect'];

//   @override
//   void initState() {
//     super.initState();
//     fetchLeadHistory();
//   }

//   Future<void> fetchLeadHistory() async {
//     try {
//       final id = int.tryParse(widget.leadID);
//       if (id == null) throw Exception("Invalid lead ID");

//       final result = await Userdetailedsalestrackerworkflow().fetchLeadById(id);

//       setState(() {
//         allRecords = result;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   List<Userdetailedsalestracker> get filteredRecords {
//     List<Userdetailedsalestracker> records = List.from(allRecords);

//     if (selectedStage != null) {
//       records = records.where((r) => r.stage == selectedStage).toList();
//     }

//     if (sortOption == 'DESC') {
//       records.sort((a, b) => (b.amount ?? 0).compareTo(a.amount ?? 0));
//     } else if (sortOption == 'ASC') {
//       records.sort((a, b) => (a.amount ?? 0).compareTo(b.amount ?? 0));
//     }

//     return records;
//   }

//   String formatCurrency(double value) {
//     final formatter = NumberFormat.currency(locale: "en_IN", symbol: "₹", decimalDigits: 2);
//     return formatter.format(value);
//   }

//   Widget buildCard(Userdetailedsalestracker record, int index) {
//     final isClosure = record.stage.toLowerCase() == 'closure';

//     String formattedDateTime = '';
//     try {
//       final createdDate = DateTime.parse(record.createdAt);
//       formattedDateTime = DateFormat('dd MMM yyyy, hh:mm a').format(createdDate);
//     } catch (_) {
//       formattedDateTime = record.createdAt;
//     }

//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       margin: const EdgeInsets.symmetric(vertical: 8),
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.white, Color(0xFFE3F2FD)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.all(Radius.circular(12)),
//         ),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("#${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 10),
//             buildRow("Date", formattedDateTime),
//             buildRow("Organization", record.organizationName),
//             buildStageRow(record.stage, isClosure),
//             buildRow("Value", formatCurrency(record.amount ?? 0)),
//             buildRow("Remarks", record.description ?? "-", maxLines: 3),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildRow(String label, String text, {int maxLines = 1}) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 6),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
//           Expanded(
//             child: Text(
//               text,
//               overflow: TextOverflow.ellipsis,
//               maxLines: maxLines,
//               style: const TextStyle(fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildStageRow(String stage, bool isClosure) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 6),
//       child: Row(
//         children: [
//           const Text("Stage: ", style: TextStyle(fontWeight: FontWeight.bold)),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: isClosure ? Colors.green[50] : Colors.blue[50],
//               border: Border.all(color: isClosure ? Colors.green : Colors.blue),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               stage,
//               style: TextStyle(
//                 color: isClosure ? Colors.green[800] : Colors.blue[800],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildFilterRow() {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Row(
//         children: [
//           // Sort Dropdown
//           Expanded(
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 value: sortOption,
//                 isExpanded: true,
//                 hint: const Text("Sort Value"),
//                 items: const [
//                   DropdownMenuItem(value: "DESC", child: Text("DESC")),
//                   DropdownMenuItem(value: "ASC", child: Text("ASC")),
//                 ],
//                 onChanged: (value) => setState(() => sortOption = value),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Stage Dropdown
//           Expanded(
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 value: selectedStage,
//                 isExpanded: true,
//                 hint: const Text("Stage"),
//                 items: stageOptions.map((stage) {
//                   return DropdownMenuItem(value: stage, child: Text(stage));
//                 }).toList(),
//                 onChanged: (value) => setState(() => selectedStage = value),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Reset Button
//           TextButton(
//             onPressed: () {
//               setState(() {
//                 selectedStage = null;
//                 sortOption = null;
//               });
//             },
//             style: TextButton.styleFrom(foregroundColor: Colors.deepPurple),
//             child: const Text("RESET"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Lead History")),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   buildFilterRow(),
//                   Expanded(
//                     child: filteredRecords.isEmpty
//                         ? const Center(child: Text("No records found."))
//                         : ListView.builder(
//                             itemCount: filteredRecords.length,
//                             itemBuilder: (context, index) {
//                               return buildCard(filteredRecords[index], index);
//                             },
//                           ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }
