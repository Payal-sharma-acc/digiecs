class UpdateTaskRequest {
  final int taskId;
  final String TaskName;
  final String UserID;
  final String Description;
  final String TargetDate;
  final String DueDate;
  final String AssignedBy;   

  UpdateTaskRequest({
    required this.taskId,
    required this.TaskName,
    required this.UserID,
    required this.Description,
    required this.TargetDate,
    required this.DueDate,
    required this.AssignedBy,

  });

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      "taskId": taskId,
      "TaskName": TaskName,
      "UserID": UserID,
      "Description": Description,
      "TargetDate": TargetDate,
      "DueDate": DueDate,
      "AssignedBy": AssignedBy,

    };
  }
}
