import 'dart:convert';
import 'package:digicode/models/department_model.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Departmentworkflow {
  Future<List<Department>> getDepartment() async {
    return await callDepartmentAPI();
  }

  Future<List<Department>> callDepartmentAPI() async {
    String url = "${EndPoints.BASEURL}/api/Department/GetDepartment";
    var response = await HttpHelpers.getRequest2(url);

    if (response != null && response.statusCode == 200) {
      List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((e) => Department.fromMap(e)).toList();  // Convert to List<Department>
    } else {
      print("Failed to fetch data.");
      return [];  // Return an empty list instead of null
    }
  }
}
