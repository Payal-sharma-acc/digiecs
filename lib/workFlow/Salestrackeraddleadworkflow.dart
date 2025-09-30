// import 'dart:convert';

// import 'package:digicode/services/EndPoints.dart';
// import 'package:digicode/services/httphelper.dart';
// class Salestrackeraddleadworkflow {
// Future<bool> callDepartmentAPI({
//   required int leadID,
//   required String contactPerson,
//   required String designation,
//   required String mobileNumber,
//   required String stage,
//   required String assignTo,
//   required String organizationName,
//   required String websiteURL,
//   required String address,
//   required String emailID,
// }) async {
//   const String url = "${EndPoints.BASEURL}/api/SaleLead/AddLead";

//   final Map<String, dynamic> data = {
//     "leadID": leadID,
//     "contactPerson": contactPerson,
//     "designation": designation,
//     "mobileNumber": mobileNumber,
//     "stage": stage,
//     "assignTo": assignTo,
//     "organizationName": organizationName,
//     "websiteURL": websiteURL,
//     "address": address,
//     "emailID": emailID,
//   };

//   try {
//     final response = await HttpHelpers.postRequestNew(url, data).timeout(
//       const Duration(seconds: 10),
//       onTimeout: () {
//         throw Exception("Request timed out");
//       },
//     );

//     if (response != null) {
//       print("Status Code: ${response.statusCode}");
//       print("Response Body: ${response.body}");

//       if (response.statusCode == 200) {
//         final jsonResponse = jsonDecode(response.body);

//         if (jsonResponse['message'] != null &&
//             jsonResponse['message'].toString().toLowerCase().contains("lead added successfully")) {
//           return true;
//         } else {
//           print("Failed to save lead. Response: $jsonResponse");
//           return false;
//         }
//       } else {
//         print("API Error: ${response.statusCode} - ${response.reasonPhrase}");
//         return false;
//       }
//     } else {
//       print("Null response received from API.");
//       return false;
//     }
//   } catch (e) {
//     print("Exception in callDepartmentAPI: $e");
//     return false;
//   }
// }
// }