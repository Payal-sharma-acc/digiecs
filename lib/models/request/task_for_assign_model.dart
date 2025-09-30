class TaskForAssign {
  final String taskName;
  final String userID;
  final String description;
  final String targetDate;
  final String dueDate;
  final String AssignedBy;

  TaskForAssign({
    required this.taskName,
    required this.userID,
    required this.description,
    required this.targetDate,
    required this.dueDate,
    required this.AssignedBy,
  });

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      "TaskName": taskName,
      "UserID": userID,
      "Description": description,
      "TargetDate": targetDate,
      "DueDate": dueDate,
      "AssignedBy": AssignedBy,
    };
  }
}
