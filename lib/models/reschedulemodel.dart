class Reschedulemodel {
  final int approvalId;
  final String userId;    // String
  final int taskId;       // Int
  final String remark;
  final String status;
  final DateTime requestDate;

  Reschedulemodel({
    required this.approvalId,
    required this.userId,
    required this.taskId,
    required this.remark,
    required this.status,
    required this.requestDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'approvalId': approvalId,
      'userId': userId,                 // String
      'taskId': taskId,                 // Int
      'remark': remark,
      'status': status,
      'requestDate': requestDate.toIso8601String(),
    };
  }
}
