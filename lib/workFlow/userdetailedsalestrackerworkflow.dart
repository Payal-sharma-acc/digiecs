// import 'dart:convert';
// import 'package:digicode/models/userdetailedsalestracker.dart';
// import 'package:digicode/services/EndPoints.dart';
// import 'package:http/http.dart' as http;

// class Userdetailedsalestrackerworkflow {
//   Future<List<Userdetailedsalestracker>> fetchLeadById(int leadID) async {
//     final String url = "${EndPoints.BASEURL}/api/SaleLead/GetByLeadID/$leadID";
//     print("response,$leadID");

//     try {
//       final response = await http.get(Uri.parse(url)).timeout(
//         const Duration(seconds: 10),
//       );

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         final List<dynamic> list = data is List ? data : [data];
//         return list.map((e) => Userdetailedsalestracker.fromJson(e)).toList();
//       } else {
//         throw Exception("Failed to fetch sale lead: ${response.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error fetching lead: $e");
//     }
//   }
// }
