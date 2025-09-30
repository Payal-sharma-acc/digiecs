class AdminSelfTaskRequest {
  final String taskName;
  final String description;
  final String targetDate;
  final String currentDate;
  final String? endDate;
  final String status;


  AdminSelfTaskRequest({
    required this.taskName,
    required this.description,
    required this.targetDate,
    required this.currentDate,
    required this.endDate,
    required this.status,
  });

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      "taskName": taskName,
      "description": description,
      "targetDate": targetDate,
      "currentDate": currentDate,
      "endDate": endDate,
      "status": status,
    };
  }
}
