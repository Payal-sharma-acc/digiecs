import 'dart:convert';
import 'package:digicode/models/add_user_response.dart';
import 'package:digicode/models/request/adduserrequest/add_user_request.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class AdminAddUserWorkflow {

  Future<AddUserResponse?> performAddTaskApi(AddUserRequest addUserRequest) async {
    AddUserResponse? response = await callAddTaskApi(addUserRequest);

    return response;
  }
  Future<AddUserResponse?> callAddTaskApi(
      AddUserRequest addUserRequest) async {
    String url =
        "${EndPoints.BASEURL}/api/User/create";
    var response = await HttpHelpers.postRequestNew(url, addUserRequest);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return AddUserResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }

}
