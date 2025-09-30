import 'dart:convert';
import '../models/add_department_response.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AddDepartmentWorkflow {
  Future<AddDepartmentResponse?> performAddDepartment(String department) async {
    AddDepartmentResponse? response = await callAddDepartment(department);

    return response;
  }
     Future<AddDepartmentResponse?> callAddDepartment(
      String? department) async {
     String url =
        "${EndPoints.BASEURL}/api/Department";
    final Map<String, dynamic> request = {
      "deptName": department,
    };
    var response = await HttpHelpers.postRequestNew(url, request);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return AddDepartmentResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
