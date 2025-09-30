import 'dart:convert';
import 'package:digicode/models/role_response.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class RolesWorkflow {
  Future<RoleResponse> getRoles() async {
    RoleResponse response = await callGetRolesAPI();
    return response;
  }
  Future<RoleResponse> callGetRolesAPI() async {
    String url = "${EndPoints.BASEURL}/api/Role/GetRoles";
    var response = await HttpHelpers.getRequest2(url);

    if (response != null && response.statusCode == 200) {
      try {
        var jsonData = json.decode(response.body);

        // jsonData should be a Map<String, dynamic>
        if (jsonData is Map<String, dynamic>) {
          return RoleResponse.fromJson(jsonData);
        } else {
          print("Error: Unexpected JSON format");
          return RoleResponse(message: 'Invalid format', roles: []);
        }
      } catch (e) {
        print("JSON Parsing Error: $e");
        return RoleResponse(message: 'Parsing failed', roles: []);
      }
    } else {
      print("Failed to fetch data. Status Code: ${response?.statusCode}");
      return RoleResponse(message: 'HTTP error', roles: []);
    }
  }

}
