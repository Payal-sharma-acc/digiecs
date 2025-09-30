class AddTaskResponse {
  final String? userTaskID;
  final String? userTaskName;
  final String? deptName;

  AddTaskResponse({
    this.userTaskID,
    this.userTaskName,
    this.deptName,
  });

  factory AddTaskResponse.fromJson(Map<String, dynamic> json) {
    return AddTaskResponse(
      userTaskID: json['userTaskID'],
      userTaskName: json['userTaskName'],
      deptName: json['deptName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userTaskID': userTaskID,
      'userTaskName': userTaskName,
      'deptName': deptName,
    };
  }
}
