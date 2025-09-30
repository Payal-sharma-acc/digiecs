
import 'package:digicode/models/request/task_submit/task_submit_by_user.dart';

import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class TaskSubmitByUserWorkflow {
  Future<String?> callTaskSubmitAPI(TaskSubmitByUser taskSubmitByUser) async {
    String url = "${EndPoints.BASEURL}/api/Task/submit";
    var response = await HttpHelpers.postRequestNew(url, taskSubmitByUser);

    if (response != null) {
      return response.body;
    } else {
      print("Failed to fetch data.");
      return null;
    }
  }
}
