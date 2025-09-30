// import 'dart:convert';

// class Usersalestrackermodel {
//   final List<Lead> leads;
//   final Dashboard? dashboard;

//   Usersalestrackermodel({
//     required this.leads,
//     this.dashboard,
//   });

//   factory Usersalestrackermodel.fromJson(Map<String, dynamic> json) {
//     return Usersalestrackermodel(
//       leads: (json['leads'] as List<dynamic>?)
//               ?.map((x) => Lead.fromJson(x))
//               .toList() ??
//           [],
//       dashboard: json['dashboard'] != null
//           ? Dashboard.fromJson(json['dashboard'])
//           : null,
//     );
//   }
// }

// class Dashboard {
//   final int prospect;
//   final int proposal;
//   final int negotiation;
//   final int closure;
//   final int totalLeads;

//   Dashboard({
//     required this.prospect,
//     required this.proposal,
//     required this.negotiation,
//     required this.closure,
//     required this.totalLeads,
//   });

//   factory Dashboard.fromJson(Map<String, dynamic> json) {
//     return Dashboard(
//       prospect: json['prospect'] ?? 0,
//       proposal: json['proposal'] ?? 0,
//       negotiation: json['negotiation'] ?? 0,
//       closure: json['closure'] ?? 0,
//       totalLeads: json['totalLeads'] ?? 0,
//     );
//   }
// }

// class Lead {
//   final int leadID;
//   final String userID;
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
//   final double? amount;
//   final String? type;

//   Lead({
//     required this.leadID,
//     required this.userID,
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
//    required this.amount,
//     this.type,
//   });

//   factory Lead.fromJson(Map<String, dynamic> json) {
//     return Lead(
//       leadID: json['leadID'] ?? 0,
//       userID: (json['userID'] ?? '').toString(),
//       contactPerson: json['contactPerson'] ?? '',
//       designation: json['designation'] ?? '',
//       mobileNumber: json['mobileNumber'] ?? '',
//       stage: (json['stage'] ?? '').trim(),
//       assignTo: json['assignTo'] ?? '',
//       organizationName: json['organizationName'] ?? '',
//       websiteURL: json['websiteURL'] ?? '',
//       address: json['address'] ?? '',
//       emailID: json['emailID'] ?? '',
//       createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
//       amount: _parseDouble(json['amount']),
//       type: json['type'],
//     );
//   }

//   static double? _parseDouble(dynamic value) {
//     if (value == null) return null;
//     if (value is int) return value.toDouble();
//     if (value is double) return value;
//     return double.tryParse(value.toString());
//   }
// }
