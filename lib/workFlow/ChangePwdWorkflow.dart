import 'dart:convert';

import 'package:digicode/models/change_pwd_response.dart';
import 'package:digicode/models/request/change_pwd/change_pwd_request.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class ChangePwdworkflow {
  Future<ChangePwdResponse?> performChangePwd(
      ChangePwdRequest changePwdRequest) async {
    ChangePwdResponse? response = await callChangePwdAPI(changePwdRequest);

    return response;
  }

  Future<ChangePwdResponse?> callChangePwdAPI(
      ChangePwdRequest changePwdRequest) async {
    String url = "${EndPoints.BASEURL}/api/Login/change-password";
    var response = await HttpHelpers.postRequestNew(url, changePwdRequest);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return ChangePwdResponse.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
