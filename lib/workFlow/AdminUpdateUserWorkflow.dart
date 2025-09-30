import 'dart:convert';
import 'package:digicode/models/add_user_response.dart';
import 'package:digicode/models/request/adduserrequest/add_user_request.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AdminUpdateUserWorkflow {

  Future<AddUserResponse?> performUpdateUserApi(AddUserRequest addUserRequest) async {
    AddUserResponse? response = await callUpdateUserApi(addUserRequest);

    return response;
  }
  Future<AddUserResponse?> callUpdateUserApi(
      AddUserRequest addUserRequest) async {
    String url =
        "${EndPoints.BASEURL}/api/User/update";
    var response = await HttpHelpers.putRequestNew(url, addUserRequest);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return AddUserResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }

}
