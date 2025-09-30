import 'dart:convert';

import 'package:digicode/models/request/task_for_assign_model.dart';

import '../models/assign_task_response_model.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Taskassignworkflow {
  Future<AssignTaskResponse?> performTaskAssign(
      TaskForAssign taskForAssign) async {
    AssignTaskResponse? response = await callTaskAssignAPI(taskForAssign);

    return response;
  }

  Future<AssignTaskResponse?> callTaskAssignAPI(
      TaskForAssign taskForAssign) async {
    String url = "${EndPoints.BASEURL}/api/Task/addTask";
    var response = await HttpHelpers.postRequestNew(url, taskForAssign);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return AssignTaskResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
  
}
