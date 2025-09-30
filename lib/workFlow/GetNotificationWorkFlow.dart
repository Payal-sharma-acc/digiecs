import 'dart:convert';
import 'package:digicode/models/notification_model.dart'; // ✅ correct model

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class GetNotificationsWorkflow {
  Future<List<NotificationModel>> getNotifications(String userId) async {
    List<NotificationModel> response = await callGetNotificationsAPI(userId);
    return response;
  }

  Future<List<NotificationModel>> callGetNotificationsAPI(String? userId) async {
    String url = "${EndPoints.BASEURL}/api/Notification/user";
    var response = await HttpHelpers.getRequest3(url, userId!);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        if (jsonData is List && jsonData.isNotEmpty) {
          return jsonData
              .map<NotificationModel>((item) => NotificationModel.fromJson(item))
              .toList();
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
