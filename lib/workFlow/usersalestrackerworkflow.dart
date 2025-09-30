// import 'dart:async';
// import 'dart:convert';
// import 'package:digicode/models/usersalestrackermodel.dart';
// import 'package:digicode/utils/Constants.dart';
// import 'package:digicode/utils/Utils.dart';
// import '../services/EndPoints.dart';
// import '../services/httphelper.dart';

// class Usersalestrackerworkflow {
//   Future<List<Lead>> callDepartmentAPI() async {
//     try {
//       final loginData = await Utils.getSavedLoginData();
//       if (loginData == null) return [];

//       String userID = loginData.user.userID;

//       if (userID.isEmpty) return [];

//       String url = "${EndPoints.BASEURL}/api/SaleLead/TotalLeads/$userID";
//       final response = await HttpHelpers.getRequestWithUserId(url, userID).timeout(
//         const Duration(seconds: 10),
//         onTimeout: () => throw TimeoutException("API Timeout"),
//       );

//       if (response == null || response.statusCode != 200) return [];

//       final decoded = jsonDecode(response.body);
//       Usersalestrackermodel tracker = Usersalestrackermodel.fromJson(decoded);
//       return tracker.leads;
//     } catch (e) {
//       print("Error fetching sales data: $e");
//       return [];
//     }
//   }
// }
