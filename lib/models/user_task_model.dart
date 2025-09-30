import 'dart:convert';

class UserTask {
  final int userTaskID;
  final String userTaskName;
  final String deptName;
  final String description;   // Task description
  final String targetDate;    // Target date
  final String dueDate;       // Due date
  final String assignedBy;    // ✅ NEW field

  UserTask({
    required this.userTaskID,
    required this.userTaskName,
    required this.deptName,
    required this.description,
    required this.targetDate,
    required this.dueDate,
    required this.assignedBy,  // ✅ constructor includes assignedBy
  });

  factory UserTask.fromJson(String source) =>
      UserTask.fromMap(json.decode(source));

  factory UserTask.fromMap(Map<String, dynamic> json) {
    return UserTask(
      userTaskID: json['userTaskID'] ?? 0,
      userTaskName: json['userTaskName'] ?? '',
      deptName: json['deptName'] ?? '',
      description: json['description'] ?? '',
      targetDate: json['targetDate'] ?? '',
      dueDate: json['dueDate'] ?? '',
      assignedBy: json['assignedBy'] ?? '',  // ✅ safely parse assignedBy
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "userTaskID": userTaskID,
      "userTaskName": userTaskName,
      "deptName": deptName,
      "description": description,
      "targetDate": targetDate,
      "dueDate": dueDate,
      "assignedBy": assignedBy,  // ✅ include in JSON
    };
  }

  String toJson() => json.encode(toMap());

  static List<UserTask> fromJsonList(String source) {
    List<dynamic> jsonList = json.decode(source);
    return jsonList.map((json) => UserTask.fromMap(json)).toList();
  }
}
