class TaskMaster {
  final int userTaskID;
  final String userTaskName;
  final String deptName;

  TaskMaster({
    required this.userTaskID,
    required this.userTaskName,
    required this.deptName,
  });

  // Factory method to create an instance from JSON
  factory TaskMaster.fromJson(Map<String, dynamic> json) {
    return TaskMaster(
      userTaskID: json['userTaskID'],
      userTaskName: json['userTaskName'],
      deptName: json['deptName'],
    );
  }

  // Convert UserTask object to JSON
  Map<String, dynamic> toJson() {
    return {
      'userTaskID': userTaskID,
      'userTaskName': userTaskName,
      'deptName': deptName,
    };
  }
}
