import 'dart:convert';
import 'package:digicode/models/user_model.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class GetUsersWorkflow {
  Future<List<User>> getUsers(String userId) async {
    List<User> response = await callGetUserAPI(userId);
    return response;
  }

  Future<List<User>> callGetUserAPI(String? userId) async {
    String url = "${EndPoints.BASEURL}/api/User";
    var response = await HttpHelpers.getRequest3(url, userId!);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return jsonData.map((user) => User.fromJson(user)).toList();
        } else {
          print("Error: API returned an empty list or invalid format");
          return [];
        }
      } catch (e) {
        print("JSON Parsing Error: $e");
        return [];
      }
    } else {
      print("Failed to fetch data. Status Code: ${response?.statusCode}");
      return [];
    }
  }
}
