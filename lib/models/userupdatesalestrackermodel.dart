// class UserUpdateSalesTrackerModel {
//   final int leadID;
//   final String organizationName;
//   final String stage;
//   final String description;
//   final String amount;
//   final String type; // Only for closure stage

//   UserUpdateSalesTrackerModel({
//     required this.leadID,
//     required this.organizationName,
//     this.stage = '',
//     this.description = '',
//    required this.amount,
//     this.type = '',
//   });

//   factory UserUpdateSalesTrackerModel.fromJson(Map<String, dynamic> json) {
//     return UserUpdateSalesTrackerModel(
//       leadID: json['leadID'] ?? 0,
//       organizationName: json['organizationName'] ?? '',
//       stage: json['stage'] ?? '',
//       description: json['description'] ?? '',
//       amount: json['amount'] ?? '',
//       type: json['type'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'leadID': leadID,
//       'organizationName': organizationName,
//       'stage': stage,
//       'description': description,
//       'amount': amount,
//       'type': type,
//     };
//   }
// }
