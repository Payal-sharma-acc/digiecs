import 'dart:convert';
import '../models/admin_self_add_response.dart';
import '../models/request/admin_self_task/admin_self_task_request.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AdminAddSelfTaskWorkflow {

  Future<AdminSelfAddResponse?> performAddTaskApi(AdminSelfTaskRequest adminselfTaskRequest) async {
    AdminSelfAddResponse? loginResponse = await callAddTaskApi(adminselfTaskRequest);

    return loginResponse;
  }
  Future<AdminSelfAddResponse?> callAddTaskApi(
      AdminSelfTaskRequest adminselfTaskRequest) async {
    String url =
        "${EndPoints.BASEURL}/api/AdminTodo";
    var response = await HttpHelpers.postRequestNew(url, adminselfTaskRequest);

    if (response != null) {
      var jsonData = json.decode(response.body);
      return AdminSelfAddResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }

}
