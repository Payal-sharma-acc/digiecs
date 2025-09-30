import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class RejectWorkflow {
  Future<Map<String, dynamic>?> rejectTask(int id) async {
    String url = "${EndPoints.BASEURL}/api/TaskLimit/reject/$id";

    print("🔎 Rejecting task at URL: $url");

    // Using HttpHelpers
    var response = await HttpHelpers.putRequestNew(url, {});

    // Debugging full response
    if (response == null) {
      print("❌ Response is NULL! Check network or HttpHelpers.");
      return null;
    }

    print("✅ Status Code: ${response.statusCode}");
    print("📦 Response Body: ${response.body}");

    if (response.statusCode == 200) {
      try {
        return jsonDecode(response.body);
      } catch (e) {
        print("❌ JSON decode failed: $e");
        return null;
      }
    } else {
      print("❌ Failed to reject task. Status Code: ${response.statusCode}");
      return null;
    }
  }
}
