import 'dart:convert';
import 'package:digicode/models/all_task.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AllTaskWorkflow {
  Future<List<AllTask>> getAllTask(String userId) async {
    List<AllTask> response = await callAllTaskAPI(userId);
    return response;
  }

  Future<List<AllTask>> callAllTaskAPI(String? userId) async {
    String url = "${EndPoints.BASEURL}/api/Task/GetUsers";
    var response = await HttpHelpers.getRequest3(url, userId!);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return jsonData.map((task) => AllTask.fromJson(task)).toList();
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
