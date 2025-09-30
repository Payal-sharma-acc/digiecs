class reschedulestatusmodel {
  final String approvalId;
  final String userId;
  final String taskId;
  final String remarks;
  final String status;
  final DateTime? requestDateTime; // Nullable now

  reschedulestatusmodel({
    required this.approvalId,
    required this.userId,
    required this.taskId,
    required this.remarks,
    required this.status,
    this.requestDateTime, // Nullable
  });

  factory reschedulestatusmodel.fromJson(Map<String, dynamic> json) {
    return reschedulestatusmodel(
      approvalId: json['approvalId']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      taskId: json['taskId']?.toString() ?? '',
      remarks: json['remark'] ?? '', // API has 'remark'
      status: json['status'] ?? '',
      requestDateTime: json['requestDate'] != null
          ? DateTime.tryParse(json['requestDate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'approvalId': approvalId,
      'userId': userId,
      'taskId': taskId,
      'remark': remarks,
      'status': status,
      'requestDate': requestDateTime?.toIso8601String(),
    };
  }
}
