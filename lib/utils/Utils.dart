import 'dart:async';
import 'dart:convert';

import 'package:digicode/models/department_user_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/login_api.dart';

class Utils {

  static void showErrorSnackbar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }


  static void showSuccessSnackbar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: Colors.green,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static Future<String?> getToken() async {
    LoginApi? userData = await Utils.getSavedLoginData();
    String? accessToken = userData?.token;
    print("token $accessToken");
    return accessToken; 
  }
  static Future<void> saveData(String key, String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, data);
    print('$key saved: $data');
  }

  static Future<void> saveLoginData(LoginApi loginData) async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(loginData.toJson()); 
    await prefs.setString('user_data', jsonString);
  }

  static Future<LoginApi?> getSavedLoginData() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('user_data');

    if (jsonString != null) {
      return LoginApi.fromJson(
          jsonDecode(jsonString));
    }
    return null;
  }
  static Future<void> saveDepartmentUserData(
      List<DepartmentUser> userData) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print("department_user_data${"Start"}");
    String userJson =
        jsonEncode(userData.map((user) => user.toJson()).toList());
    print("department_user_data$userJson");
    await prefs.setString('department_user_data', userJson);
  }

  static Future<List<DepartmentUser>> getSavedDepartmentUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('department_user_data');
    print("userJson$userJson");
    if (userJson != null) {
      List<dynamic> jsonList = jsonDecode(userJson);
      return jsonList.map((user) => DepartmentUser.fromJson(user)).toList();
    }
    return [];
  }

  static Future<List<DepartmentUser>> getUsersByDepartment(
      String department) async {
    List<DepartmentUser> allUsers = await getSavedDepartmentUserData();
    print("user${allUsers.first.name}");
    return allUsers
        .where((user) => user.departments.contains(department))
        .toList();
  }

  static Future<List<String>> getUserDepartments() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('department_user_data');

    if (userJson == null) return [];

    List<dynamic> userList = jsonDecode(userJson);
    Set<String> departmentSet = {}; 

    for (var user in userList) {
      if (user['departments'] != null && user['departments'] is List) {
        departmentSet.addAll(List<String>.from(user['departments']));
      }
    }

    return departmentSet.toList(); 
  }

  static Future<String?> getData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    print('$key get: ${prefs.getString(key)}');
    return prefs.getString(key);
  }


  static Future<void> saveBoolData(String key, bool data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, data);
    print('$key saved: $data');
  }

  static Future<bool?> getBoolData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

 
  static Future<void> saveIntData(String key, int data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(key, data);
    print('$key saved: $data');
  }

  static Future<int?> getIntData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  static Future<void> removeMPIN() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('MPIN');
    print("MPIN has been removed from SharedPreferences.");
  }

  static Future<String?> convertDateFormat(String inputDateFormat,
      String? inputDate, String outputDateFormat) async {
    DateTime parsedDate = DateFormat(inputDateFormat).parse(inputDate!);
    String formattedDate = DateFormat(outputDateFormat).format(parsedDate);
    return formattedDate;
  }

  static String formatAmount(String amount) {
    double number = double.parse(amount);

    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M'; 
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K'; 
    } else {
      return number.toString(); 
    }
  }

  static String getCurrentDate() {
    
    DateTime now = DateTime.now();
    String formattedCurrentDate = DateFormat("yyyy-MM-dd").format(now);
    return formattedCurrentDate;
  }

  static String getLastMonthDate() {
   
    DateTime now = DateTime.now();
    DateTime lastMonth = DateTime(now.year, now.month - 1, now.day);
    String formattedLastMonthDate = DateFormat("yyyy-MM-dd").format(lastMonth);
    return formattedLastMonthDate;
  }

  static String getLast3MonthDate() {
  
    DateTime now = DateTime.now();
    DateTime lastMonth = DateTime(now.year, now.month - 3, now.day);
    String formattedLast3MonthDate = DateFormat("yyyy-MM-dd").format(lastMonth);
    return formattedLast3MonthDate;
  }
 
  static String getLast6MonthDate() {
    
    DateTime now = DateTime.now();
    DateTime lastMonth = DateTime(now.year, now.month - 6, now.day);
    String formattedLast6MonthDate = DateFormat("yyyy-MM-dd").format(lastMonth);
    return formattedLast6MonthDate;
  }

  static String getLast1YearDate() {
    
    DateTime now = DateTime.now();
    DateTime lastMonth = DateTime(now.year - 1, now.month, now.day);
    String formattedLastYearDate = DateFormat("yyyy-MM-dd").format(lastMonth);
    return formattedLastYearDate;
  }
  static String formatValueWithPercentage(int value, int total) {
    if (total == 0) return "$value (0%)";
    double percent = (value / total) * 100;
    return "$value (${percent.toStringAsFixed(0)}%)";
  }
  static Color getColorFromName(String name) {
    final colors = [
      Colors.red, Colors.green, Colors.blue,
      Colors.orange, Colors.purple, Colors.teal,
      Colors.indigo, Colors.pink, Colors.brown,
    ];
    return colors[name.codeUnitAt(0) % colors.length];
  }

}
