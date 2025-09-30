import 'dart:convert';
import 'package:digicode/models/designation_response.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class DesignationWorkflow {
  Future<DesignationResponse> addDesignation(String roleName,String deptID) async {
    return await _calladdDesignationAPI(roleName,deptID);
  }

  Future<DesignationResponse> _calladdDesignationAPI(String roleName,String deptID) async {
    const String url = "${EndPoints.BASEURL}/api/Role/AddRole";
    final Map<String, dynamic> request = {
      "roleName": roleName,
      "deptID": deptID
    };

    try {
      final response = await HttpHelpers.postRequestNew(url, request);

      if (response != null && response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData is Map<String, dynamic>) {
          return DesignationResponse.fromJson(jsonData);
        } else {
          print("Error: Unexpected JSON format");
          return DesignationResponse(
            success: false,
            message: 'Invalid format',
            data: DesignationData(roleID: -1, roleName: ''),
          );
        }
      } else {
        print("Failed to fetch data. Status Code: ${response?.statusCode}");
        return DesignationResponse(
          success: false,
          message: 'HTTP error',
          data: DesignationData(roleID: -1, roleName: ''),
        );
      }
    } catch (e) {
      print("JSON Parsing Error: $e");
      return DesignationResponse(
        success: false,
        message: 'Parsing failed',
        data: DesignationData(roleID: -1, roleName: ''),
      );
    }
  }
}
