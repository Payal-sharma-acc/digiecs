import 'dart:convert';
import 'package:digicode/models/reschedulemodel.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Rescheduleworkflow {
  Future<bool> requestTaskLimit(Reschedulemodel model) async {
    String url = "${EndPoints.BASEURL}/api/TaskLimit/request";

    print("🔹 Request JSON: ${jsonEncode(model.toJson())}");

    var response = await HttpHelpers.postRequestNew(url, model.toJson());

    print("🔹 Response: ${response?.statusCode} => ${response?.body}");

    if (response != null && (response.statusCode == 200 || response.statusCode == 201)) {
      return true;
    } else {
      print("❌ Failed to request task limit. Status: ${response?.statusCode}");
      return false;
    }
  }
  Future<bool> approveTaskLimit(int id) async {
    String url = "${EndPoints.BASEURL}/api/TaskLimit/approve/$id";

    print("🔹 Approving taskLimitId: $id");

    var response = await HttpHelpers.putRequestNew(url, null);

    print("🔹 Response: ${response?.statusCode} => ${response?.body}");

    if (response != null && (response.statusCode == 200 || response.statusCode == 204)) {
      return true;
    } else {
      print("❌ Failed to approve task limit. Status: ${response?.statusCode}");
      return false;
    }
  }
}
