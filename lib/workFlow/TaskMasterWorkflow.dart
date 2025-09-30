import 'dart:convert';

import '../models/task_master_model.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Taskmasterworkflow {
  Future<List<TaskMaster>> getTask(String department) async {
    List<TaskMaster> response = await callTaskAPI(department);
    return response;
  }

  Future<List<TaskMaster>> callTaskAPI(String? department) async {
    String url = "${EndPoints.BASEURL}/api/UserTask";
    var response = await HttpHelpers.getRequest3(url, department!);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return jsonData.map((task) => TaskMaster.fromJson(task)).toList();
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
