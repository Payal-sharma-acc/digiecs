// import 'dart:convert';
// import 'package:digicode/services/EndPoints.dart';
// import 'package:http/http.dart' as http;
// import 'package:digicode/models/userdetailedsalestracker.dart';

// class Usersalestrackerupdateworkflow {
//   /// Sends updated lead value to the backend
//   static Future<bool> addLeadValue(Map<String, dynamic> payload) async {
//     try {
//       final uri = Uri.parse('${EndPoints.BASEURL}/api/SaleLead/AddValue');

//       final response = await http.post(
//         uri,
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//           // 'Authorization': 'Bearer YOUR_TOKEN', // Uncomment if required
//         },
//         body: jsonEncode(payload),
//       );

//       if (response.statusCode == 200) {
//         print('Lead value updated successfully');
//         return true;
//       } else {
//         print('Failed to update lead. Status: ${response.statusCode}');
//         print('Response body: ${response.body}');
//         return false;
//       }
//     } catch (e) {
//       print('Error updating lead: $e');
//       return false;
//     }
//   }

//   /// Fetches lead data for a given ID
//   static Future<List<Userdetailedsalestracker>> fetchLeadById(int leadID) async {
//     try {
//       final uri = Uri.parse('${EndPoints.BASEURL}/api/SaleLead/GetByLeadID/$leadID');

//       final response = await http.get(uri).timeout(const Duration(seconds: 10));

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         final List<dynamic> list = data is List ? data : [data];
//         return list.map((e) => Userdetailedsalestracker.fromJson(e)).toList();
//       } else {
//         throw Exception("Failed to fetch lead. Status: ${response.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error fetching lead: $e");
//     }
//   }
// }
