import 'dart:convert';
import 'package:digicode/models/marigold_admin_self_add_response.dart';
import '../models/request/admin_self_task/marigold_admin_self_task_request.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class MarigoldAdminAddSelfTaskWorkflow {

    Future<MarigoldAdminSelfAddResponse?> performAddTaskApi(MarigoldAdminSelfTaskRequest adminselfTaskRequest) async {
    MarigoldAdminSelfAddResponse? loginResponse = await callAddTaskApi(adminselfTaskRequest);

    return loginResponse;
  }
  Future<MarigoldAdminSelfAddResponse?> callAddTaskApi(
      MarigoldAdminSelfTaskRequest adminselfTaskRequest) async {
    String url =
        "${EndPoints.BASEURL}/api/AdminTodo";
    var response = await HttpHelpers.postRequestNew(url, adminselfTaskRequest);

    if (response != null) {
      var jsonData = json.decode(response.body);
      print(jsonData);
      return MarigoldAdminSelfAddResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }

}
