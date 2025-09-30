import 'dart:convert';
import '../models/add_task_response.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AdminAddTaskWorkflow {
  Future<AddTaskResponse> addTask(String userTaskName,String deptName) async {
    return await _calladdTaskAPI(userTaskName,deptName);
  }

  Future<AddTaskResponse> _calladdTaskAPI(String userTaskName,String deptName) async {
    const String url = "${EndPoints.BASEURL}/api/UserTask";
    final Map<String, dynamic> request = {
      "userTaskName": userTaskName,
      "deptName": deptName
    };

    try {
      final response = await HttpHelpers.postRequestNew(url, request);

      if (response != null && response.statusCode == 201) {
        final jsonData = json.decode(response.body);

        if (jsonData is Map<String, dynamic>) {
          return AddTaskResponse.fromJson(jsonData);
        } else {
          print("Error: Unexpected JSON format");
          return AddTaskResponse(
            userTaskID: "0",
            userTaskName: '',
            deptName: ''
          );
        }
      } else {
        print("Failed to fetch data. Status Code: ${response?.statusCode}");
        return AddTaskResponse(
            userTaskID: "0",
            userTaskName: '',
            deptName: ''
        );
      }
    } catch (e) {
      print("JSON Parsing Error: $e");
      return AddTaskResponse(
          userTaskID: "0",
          userTaskName: '',
          deptName: ''
      );
    }
  }
}
