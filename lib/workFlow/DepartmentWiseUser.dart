import 'dart:convert';
import '../models/department_user_model.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class DepartmentwiseuserWorkflow {
  Future<List<DepartmentUser>> getDepartmentUsers(String userId) async {
    List<DepartmentUser> response = await callDepartmentWiseUserAPI(userId);
    return response;
  }

  Future<List<DepartmentUser>> callDepartmentWiseUserAPI(String? userId) async {
    String url = "${EndPoints.BASEURL}/api/User";
    var response = await HttpHelpers.getRequest3(url, userId!);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return jsonData.map((user) => DepartmentUser.fromJson(user)).toList();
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
