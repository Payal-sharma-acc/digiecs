class MarigoldAdminSelfAddResponse {
  final int taskId;
  final String? message;
  /* final String? description;
  final DateTime? currentDate;
  final DateTime? targetDate;
  final DateTime? endDate;
  final String? status;*/

  MarigoldAdminSelfAddResponse({
    required this.taskId,
    required this.message/*,
    required this.description,
    required this.currentDate,
    required this.targetDate,
    required this.endDate,
    required this.status*/
  });

  // Factory method to create an instance from JSON
  factory MarigoldAdminSelfAddResponse.fromJson(Map<String, dynamic> json) {
    return MarigoldAdminSelfAddResponse(
      taskId: json['taskId'],
      message: json['message'],
      /* description: json['description'].trim(),
      currentDate: DateTime.parse(json['currentDate']),
      targetDate: DateTime.parse(json['targetDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      status: json['status'],*/
    );
  }

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      'taskID': taskId,
      'message': message/*,
      'description': description,
      'currentDate': currentDate?.toIso8601String(),
      'targetDate': targetDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status,*/
    };
  }
}
