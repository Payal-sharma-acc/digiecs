import 'dart:convert';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';
import '../models/reschedulestatusmodel.dart';

class RescheduleStatusWorkflow {
  Future<reschedulestatusmodel?> getRescheduleStatus(String taskId) async {
    final url = "${EndPoints.BASEURL}/api/TaskLimit/all-request";

    try {
      print("📡 Fetching status for taskId: $taskId");
      final response = await HttpHelpers.getRequest2(url);

      if (response == null) {
        print("❌ No response from API");
        return null;
      }

      print("📦 Status Code: ${response.statusCode}");
      print("📦 Raw Response: ${response.body}");

      final jsonData = jsonDecode(response.body);

      // If API returns list of requests → find correct one
      if (jsonData is List) {
        final record = jsonData.firstWhere(
          (item) =>
              item["taskId"].toString() == taskId,
          orElse: () => null,
        );

        if (record != null) {
          return reschedulestatusmodel.fromJson(record);
        }
      }

      // If API returns single object
      if (jsonData is Map<String, dynamic>) {
        if (jsonData["taskId"].toString() == taskId) {
          return reschedulestatusmodel.fromJson(jsonData);
        }
      }

      print("⚠️ No matching record found for taskId: $taskId");
      return null;
    } catch (e) {
      print("❌ Error in getRescheduleStatus: $e");
      return null;
    }
  }
}
