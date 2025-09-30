class AdminSelfAddResponse {
  final int taskID;
  final String? taskName;
  final String? description;
  final DateTime? currentDate;
  final DateTime? targetDate;
  final DateTime? endDate;
  final String? status;

  AdminSelfAddResponse({
    required this.taskID,
    required this.taskName,
    required this.description,
    required this.currentDate,
    required this.targetDate,
    required this.endDate,
    required this.status,
  });

  factory AdminSelfAddResponse.fromJson(Map<String, dynamic> json) {
    return AdminSelfAddResponse(
      taskID: json['taskID'] ?? 0,
      taskName: json['taskName'] as String?,
      description: json['description']?.toString().trim(),
      currentDate: _parseDate(json['currentDate']),
      targetDate: _parseDate(json['targetDate']),
      endDate: _parseDate(json['endDate']),
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taskID': taskID,
      'taskName': taskName,
      'description': description,
      'currentDate': currentDate?.toIso8601String(),
      'targetDate': targetDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status,
    };
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }
}
