import 'dart:convert';

import 'package:digicode/models/user_task_model.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class TaskWorkflow {
  Future<UserTask?> getDashboard(String department) {
    return callDashboardAPI(department);
  }

  Future<UserTask?> callDashboardAPI(String? department) async {
    String url = "${EndPoints.BASEURL}/api/UserTask";
    var response = await HttpHelpers.getRequest3(url, department!);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return jsonData;
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
