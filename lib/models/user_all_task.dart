class UserAllTask {
  final int taskID;
  final String taskName;
  final String userID;
  final DateTime? createDate;
  final DateTime? targetDate;
  final DateTime? dueDate;
  final DateTime? endDate;
  final String description;
  final String? remark;
  final List<String> departments;

  UserAllTask({
    required this.taskID,
    required this.taskName,
    required this.userID,
    required this.createDate,
    required this.targetDate,
    required this.dueDate,
    this.endDate,
    required this.description,
    this.remark,
    required this.departments,
  });

  factory UserAllTask.fromJson(Map<String, dynamic> json) {
    return UserAllTask(
      taskID: json['taskID'] ?? 0,
      taskName: json['taskName'] ?? 'Untitled',
      userID: (json['userID'] ?? '').toString().trim(),
      createDate: _parseDate(json['createDate']),
      targetDate: _parseDate(json['targetDate']),
      dueDate: _parseDate(json['dueDate']),
      endDate: _parseDate(json['endDate']),
      description: json['description'] ?? '',
      remark: json['remark'],
      departments: (json['Department'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taskID': taskID,
      'taskName': taskName,
      'userID': userID,
      'createDate': createDate?.toIso8601String(),
      'targetDate': targetDate?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'description': description,
      'remark': remark,
      'Departments': departments,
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
