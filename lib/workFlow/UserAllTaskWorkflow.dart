import 'dart:convert';
import '../models/user_all_task.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class UserAllTaskWorkflow {
  Future<Map<String, dynamic>> getUserAllTaskWithRaw(String userId) async {
    return await callUserAllTaskAPI(userId);
  }

  Future<Map<String, dynamic>> callUserAllTaskAPI(String? userId) async {
    const String url = "${EndPoints.BASEURL}/api/Task/GetUser";
    final response = await HttpHelpers.getRequest3(url, userId!);

    if (response != null && response.statusCode == 200) {
      try {
        final jsonData = json.decode(response.body);

        if (jsonData is List) {
          final tasks = jsonData.map((e) => UserAllTask.fromJson(e)).toList();
          return {'tasks': tasks, 'raw': ''};
        } else {
          return {'tasks': [], 'raw': 'Unexpected response: ${response.body}'};
        }
      } catch (e) {
        return {'tasks': [], 'raw': 'Parsing error: $e\\n${response.body}'};
      }
    } else {
      print('Response Status: ${response?.statusCode}\\n${response?.body}');
      return {
        'tasks': [],
        'raw': 'No tasks found for this user.'
      };
    }
  }

}
