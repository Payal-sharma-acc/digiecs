import 'dart:convert';
import 'package:digicode/models/add_user_response.dart';

import 'package:digicode/models/updateleadmodel.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Updateuserworkflow {
  Future<AddUserResponse?> performUpdateUserApi(
      Updateleadmodel updateleadmodel) async {
    AddUserResponse? response = await callUpdateUserApi(updateleadmodel);

    return response;
  }

  Future<AddUserResponse?> callUpdateUserApi(
      Updateleadmodel addUserRequest) async {
    String url = "${EndPoints.BASEURL}/api/SaleLead/UpdateLead";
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


  // Future<AddUserResponse?> performUpdateUserApi(Getuserlistmodel getuserlistmodel) async {
  //   AddUserResponse? response = await GetSalesUsers(getuserlistmodel);

  //   return response;
  // }
  // Future<AddUserResponse?> GetSalesUsers(
  //     Getuserlistmodel addUserRequest) async {
  //     // Get saved login data
  //   final loginData = await Utils.getSavedLoginData();
  //  if (loginData == null || loginData.user.userID == null) {
  //     print("❌ No userID found. Returning empty list.");
  //     return [];
  //   }
  //   String UserID = loginData.user.userID!;
  //   String url =
  //       "${EndPoints.BASEURL}/api/SalesUser/GetList/$UserID";
  //   var response = await HttpHelpers.putRequestNew(url, addUserRequest);

  //   if (response != null && response.statusCode == 200) {
  //     var jsonData = json.decode(response.body);
  //     return AddUserResponse.fromJson(jsonData);
  //   } else {
  //     print("Failed to fetch data.");
  //     return null;
  //   }
  // }





