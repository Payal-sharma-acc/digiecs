// import 'dart:async';
// import 'dart:convert';
// import 'package:digicode/models/SalesTracker.dart';
// import 'package:digicode/utils/Constants.dart';
// import 'package:digicode/utils/Utils.dart';
// import '../services/EndPoints.dart';
// import '../services/httphelper.dart';

// class Salestrackerworkflow {
//   Future<List<Lead>> callDepartmentAPI(String userId) async {
//     // Get saved login data
//     final loginData = await Utils.getSavedLoginData();
//     if (loginData == null) {
//       print("❌ No userID found. Returning empty list.");
//       return [];
//     }
//     String UserID = loginData.user.userID;
//     String url = "${EndPoints.BASEURL}/api/SaleLead/GetAll/$UserID";
//     print("API URL: $url");
//     print("user id : $UserID");

//     try {
//       var response =
//           await HttpHelpers.getRequestWithUserId(url, UserID).timeout(
//         const Duration(seconds: 10),
//         onTimeout: () {
//           print("Request timed out");
//           throw TimeoutException("Request timed out");
//         },
//       );
//       if (response == null) {
//         print("Response is null");
//         return [];
//       }
//       if (response.statusCode == 200) {
//         try {
//           final decoded = safeJsonDecode(response.body);
//           if (decoded == null) {
//             print("Failed to decode JSON. Returning empty list.");
//             return [];
//           }
//           SalesTracker tracker = SalesTracker.fromJson(decoded);
//           return tracker.leads;
//         } catch (e) {
//           print("Error parsing SalesTracker: $e");
//           return [];
//         }
//       } else {
//         print("API Error: ${response.statusCode} - ${response.reasonPhrase}");
//         print("Raw Error Body: ${response.body}");
//         return [];
//       }
//     } on TimeoutException catch (_) {
//       print("Timeout Exception caught");
//       return [];
//     } catch (e) {
//       print("Exception in callDepartmentAPI: $e");
//       return [];
//     }
//   }

//   dynamic safeJsonDecode(String responseBody) {
//     try {
//       return jsonDecode(responseBody);
//     } catch (e) {
//       print("JSON Decode Error: $e");
//       print("Raw Response Body: $responseBody");
//       return null;
//     }
//   }
// }
