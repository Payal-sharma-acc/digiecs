import 'dart:convert';
import 'package:digicode/utils/Constants.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class approveworkflow {
  /// Approve Task Limit by ID
  Future<bool> approveTaskLimit(int approvalId) async {
    String url = "${EndPoints.BASEURL}/api/TaskLimit/approve/$approvalId";
 print("Approve failed: ${approvalId}");
    try {
      final response = await HttpHelpers.putRequestNew(url, {});

      if (response?.statusCode == 200 || response?.statusCode == 204) {
        return true;
      } else {
        print("Approve failed: ${response?.body}");
        return false;
      }
    } catch (e) {
      print("Error approving task limit: $e");
      return false;
    }
  }
}
