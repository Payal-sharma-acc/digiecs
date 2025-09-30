// class Userdetailedsalestracker {
//   final int leadRecordID;
//   final int leadID;
//   final String organizationName; // Used as Lead Name
//   final String description;      // Used as Remark
//   final String? type;
//   final double amount;
//   final double? value;
//   final String stage;
//   final String createdAt;        // Used as Date

//   Userdetailedsalestracker({
//     required this.leadRecordID,
//     required this.leadID,
//     required this.organizationName,
//     required this.description,
//     required this.type,
//     required this.amount,
//     required this.value,
//     required this.stage,
//     required this.createdAt,
//   });

//   factory Userdetailedsalestracker.fromJson(Map<String, dynamic> json) {
//     return Userdetailedsalestracker(
//       leadRecordID: json['leadRecordID'] ?? 0,
//       leadID: json['leadID'] ?? 0,
//       organizationName: json['organizationName'] ?? '',
//       description: json['description'] ?? '',
//       type: json['type'],
//       amount: (json['amount'] ?? 0).toDouble(),
//       value: (json['value'] ?? json['Value'] ?? 0).toDouble(),
//       stage: json['stage'] ?? '',
//       createdAt: json['createdAt'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'leadRecordID': leadRecordID,
//       'leadID': leadID,
//       'organizationName': organizationName,
//       'description': description,
//       'type': type,
//       'amount': amount,
//       'value': value,
//       'stage': stage,
//       'createdAt': createdAt,
//     };
//   }
// }
