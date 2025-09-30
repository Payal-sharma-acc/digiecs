// import 'dart:convert';

// class SalesTracker {
//   final List<Lead> leads;

//   SalesTracker({required this.leads});

//   factory SalesTracker.fromJson(dynamic json) {
//     if (json is List) {
//       // Case 1: API returns a list of leads directly
//       return SalesTracker(
//         leads: json.map((x) => Lead.fromJson(x)).toList(),
//       );
//     } else if (json is Map<String, dynamic> && json.containsKey('totalLeads')) {
//       // Case 2: API returns a map with 'totalLeads'
//       final totalLeads = json['totalLeads'] as List<dynamic>;
//       return SalesTracker(
//         leads: totalLeads.map((x) => Lead.fromJson(x)).toList(),
//       );
//     } else {
//       // Handle unexpected format
//       return SalesTracker(leads: []);
//     }
//   }

//   Map<String, dynamic> toJson() => {
//         'leads': leads.map((x) => x.toJson()).toList(),
//       };

//   static SalesTracker fromJsonString(String jsonString) {
//     final decoded = jsonDecode(jsonString);
//     return SalesTracker.fromJson(decoded);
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
//   final String type;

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
//     required this.amount,
//     required this.type,
//   });

//   factory Lead.fromJson(Map<String, dynamic> json) {
//     return Lead(
//       leadID: json['leadID'] ?? 0,
//       contactPerson: json['contactPerson'] ?? '',
//       designation: json['designation'] ?? '',
//       mobileNumber: json['mobileNumber'] ?? '',
//       stage: json['stage'] ?? '',
//       assignTo: json['assignTo'] ?? '',
//       organizationName: json['organizationName'] ?? '',
//       websiteURL: json['websiteURL'] ?? '',
//       address: json['address'] ?? '',
//       emailID: json['emailID'] ?? '',
//      userID: (json['userID'] ?? '').toString(),
//       createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
//       amount: json['amount'] == null
//           ? null
//           : (json['amount'] is int
//               ? (json['amount'] as int).toDouble()
//               : (json['amount'] as double)),
//       type: json['type'] ?? '',
//     );
//   }

//   get status => null;

//   Map<String, dynamic> toJson() {
//     return {
//       'leadID': leadID,
//       'userID' : userID,
//       'contactPerson': contactPerson,
//       'designation': designation,
//       'mobileNumber': mobileNumber,
//       'stage': stage,
//       'assignTo': assignTo,
//       'organizationName': organizationName,
//       'websiteURL': websiteURL,
//       'address': address,
//       'emailID': emailID,
//       'createdAt': createdAt.toIso8601String(),
//       'amount': amount,
//       'type': type,
//     };
//   }
// }
