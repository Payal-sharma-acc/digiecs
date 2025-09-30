import 'dart:convert';
import 'package:digicode/models/admin_to_do_list.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Admintodolistworkflow {
  Future<List<AdminToDoList>> callDepartmentAPI(String userId) async {
    //String url = "${EndPoints.BASEURL}/api/AdminTodo";
    String url = "${EndPoints.BASEURL}/api/AdminTodo/user";///marigold
    var response = await HttpHelpers.getRequest3(url,userId);

    if (response != null) {
      List<dynamic> jsonData = json.decode(response.body);
      //print("$jsonData");
      return jsonData
          .map((e) => AdminToDoList.fromMap(e))
          .toList(); // Convert to List<Department>
    } else {
      print(response?.statusCode);
      return []; // Return an empty list instead of null
    }
  }
}
