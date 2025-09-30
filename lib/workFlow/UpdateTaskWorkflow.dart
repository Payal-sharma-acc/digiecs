

import '../models/request/updateTask/update_task_request.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class UpdateTaskflow {
  Future<String?> performUpdateTask(
      UpdateTaskRequest updateTask) async {
    String? response = await callUpdateTaskAPI(updateTask);
    return response;
  }

  Future<String?> callUpdateTaskAPI(
      UpdateTaskRequest updateTask) async {
    String url = "${EndPoints.BASEURL}/api/Task/updateTask";
    var response = await HttpHelpers.putRequestNew(url, updateTask);

    if (response != null && response.statusCode == 200) {
      var jsonData = response.body;
      return jsonData;
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
