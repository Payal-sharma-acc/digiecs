import 'dart:convert';

class AdminToDoList {
  final int taskID;
  final String taskName;
  final String description;
  final DateTime currentDate;
  final DateTime targetDate;
  final DateTime? endDate;
  final String status;

  AdminToDoList({
    required this.taskID,
    required this.taskName,
    required this.description,
    required this.currentDate,
    required this.targetDate,
    this.endDate,
    required this.status,
  });

  // Convert JSON to Dart object
  factory AdminToDoList.fromMap(Map<String, dynamic> json) {
    return AdminToDoList(
      taskID: json['taskID'],
      taskName: json['taskName'],
      description: json['description'],
      currentDate: DateTime.parse(json['currentDate']),
      targetDate: DateTime.parse(json['targetDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      status: json['status'],
    );
  }

  // Convert Dart object to JSON
  Map<String, dynamic> toMap() {
    return {
      'taskID': taskID,
      'taskName': taskName,
      'description': description,
      'currentDate': currentDate.toIso8601String(),
      'targetDate': targetDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'status': status,
    };
  }
  static List<AdminToDoList> fromJsonList(String jsonString) {
    Iterable decoded = jsonDecode(jsonString);
    return decoded.map((task) => AdminToDoList.fromMap(task)).toList();
  }

  static String toJsonList(List<AdminToDoList> tasks) {
    return jsonEncode(tasks.map((task) => task.toMap()).toList());
  }
}
