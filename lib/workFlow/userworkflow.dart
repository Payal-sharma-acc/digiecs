// workFlow/UserWorkflow.dart
import 'dart:convert';
import 'package:digicode/models/login_api.dart';
import 'package:digicode/services/EndPoints.dart';
import 'package:http/http.dart' as http;
import 'package:digicode/utils/Utils.dart';
import 'package:digicode/models/userfetchmodel.dart'; // Import the correct model

class UserWorkflow {
  Future<List<Userfetchmodel>> getAllUsers() async {
    try {
      LoginApi? userData = await Utils.getSavedLoginData();
      const String apiUrl = '${EndPoints.BASEURL}/api/User/getall';
      
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${userData?.token}',
        },
      );
      print(response.body);

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Userfetchmodel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      print("Error in UserWorkflow: $e");
      throw e;
    }
  }
}