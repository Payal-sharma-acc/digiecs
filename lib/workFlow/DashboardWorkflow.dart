import 'dart:convert';

import 'package:digicode/models/task_status_model.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class DashboardWorkflow {
  Future<TaskStatus?> getDashboard(String userId) {
    return callDashboardAPI(userId);
  }

  Future<TaskStatus?> callDashboardAPI(String? userId) async {
    String url = "${EndPoints.BASEURL}/api/AdminDashboard/taskstats";
    var response = await HttpHelpers.getRequest3(url, userId!);
    print("callDashboardAPI");
    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return TaskStatus.fromJson(
              jsonData[0]); // ✅ Correctly map the first object
        } else {
          print("Error: API returned an empty list or invalid format");
          return null;
        }
      } catch (e) {
        print("JSON Parsing Error: $e");
        return null;
      }
    } else {
      print("Failed to fetch data. Status Code: ${response?.statusCode}");
      return null;
    }
  }
}
