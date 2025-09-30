class AllTask {
  final int taskID;
  final String? name;
  final String? taskName;
  final String? userID;
  final DateTime? createDate;
  final DateTime? targetDate;
  final DateTime? dueDate;
  final DateTime? endDate;
  final String description;
  final String? remark;
  final List<String>? departments;
  final String? assignedBy;

  AllTask({
    required this.taskID,
    required this.name,
    required this.taskName,
    required this.userID,
    required this.createDate,
    required this.targetDate,
    required this.dueDate,
    this.endDate,
    required this.description,
    this.remark,
    required this.departments,
    required this.assignedBy,
  });

  factory AllTask.fromJson(Map<String, dynamic> json) {
    return AllTask(
      taskID: json['taskID'] ?? 0,
      name: json['name'] as String?,
      taskName: json['taskName'] as String?,
      userID: (json['userID'] ?? '').toString(),
      createDate: _parseDate(json['createDate']),
      targetDate: _parseDate(json['targetDate']),
      dueDate: _parseDate(json['dueDate']),
      endDate: _parseDate(json['endDate']),
      description: json['description'] ?? '',
      remark: json['remark'],
      departments: (json['departments'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      assignedBy: (json['assignedBy'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taskID': taskID,
      'name': name,
      'taskName': taskName,
      'userID': userID,
      'createDate': createDate?.toIso8601String(),
      'targetDate': targetDate?.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'description': description,
      'remark': remark,
      'departments': departments,
      'assignedBy':assignedBy,
    };
  }

  AllTask copyWith({
    int? taskID,
    String? name,
    String? taskName,
    String? userID,
    DateTime? createDate,
    DateTime? targetDate,
    DateTime? dueDate,
    DateTime? endDate,
    String? description,
    String? remark,
    List<String>? departments,
  }) {
    return AllTask(
      taskID: taskID ?? this.taskID,
      name: name ?? this.name,
      taskName: taskName ?? this.taskName,
      userID: userID ?? this.userID,
      createDate: createDate ?? this.createDate,
      targetDate: targetDate ?? this.targetDate,
      dueDate: dueDate ?? this.dueDate,
      endDate: endDate ?? this.endDate,
      description: description ?? this.description,
      remark: remark ?? this.remark,
      departments: departments ?? this.departments,
      assignedBy:assignedBy ?? this.assignedBy,
    );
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
