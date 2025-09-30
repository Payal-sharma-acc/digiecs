import 'dart:convert';


import '../models/forgot_pwd_api.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class ForgotpwdWorkflow {
  Future<ForgotPwdApi?> performForgotPwdApi(String email) async {
    ForgotPwdApi? loginResponse = await callForgotPwdApi(email);

    return loginResponse;
  }


  Future<ForgotPwdApi?> callForgotPwdApi(
      String? email) async {
    String url =
        "${EndPoints.BASEURL}/api/Login/forgot-password";
    final Map<String, dynamic> request = {
      "email": email
    };
    var response = await HttpHelpers.postRequestNew(url, request);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return ForgotPwdApi.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
