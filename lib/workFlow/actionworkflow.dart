import 'dart:convert';
import 'package:digicode/models/actionmodel.dart';
import 'package:digicode/models/user_task_model.dart';
import 'package:digicode/services/httphelper.dart';
import 'package:http/http.dart' as http;
import '../services/EndPoints.dart';

class actionworkflow {
  Future<List<ActionModel>> getPendingTasks() async {
    final url = "${EndPoints.BASEURL}/api/TaskLimit/pending";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((item) => ActionModel.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load pending tasks");
    }
  }
Future<UserTask?> getTaskDetails(int taskId) async {
  try {
    final url = "${EndPoints.BASEURL}/api/userTask/GetUsers/$taskId";
    final response = await HttpHelpers.getRequest2(url);

    if (response != null && response.statusCode == 200) {
      return UserTask.fromMap(jsonDecode(response.body));
    } else {
      print("Failed to fetch task details. Status: ${response?.statusCode}");
    }
  } catch (e) {
    print("Error fetching task details: $e");
  }
  return null;
}
  Future<bool> approveTask(int approvalId) async {
    final url = "${EndPoints.BASEURL}/api/TaskLimit/approve/$approvalId";
    final response = await http.put(Uri.parse(url));
    return response.statusCode == 200;
  }

  
}
