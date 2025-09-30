import 'dart:convert';

import 'package:digicode/models/login_api.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';
import '../utils/Utils.dart';

class LoginWorkflow {
  Future<LoginApi?> performLogin(String email, String password, String fcmToken) async {
  LoginApi? loginResponse = await callLoginAPI(email, password,fcmToken);
  
    if (loginResponse != null) {
      await Utils.saveLoginData(loginResponse);
    }

    return loginResponse;
  }

  Future<LoginApi?> callLoginAPI(
      String? email, String password, String fcmToken) async {
    String url =
        "${EndPoints.BASEURL}/api/Login/login";
    final Map<String, dynamic> request = {
      "email": email,
      "password": password,
      "FcmToken": fcmToken
    };
    var response = await HttpHelpers.postRequestNew(url, request);

    if (response != null && response.statusCode == 200) {
      var jsonData = json.decode(response.body);
      return LoginApi.fromJson(jsonData);
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
