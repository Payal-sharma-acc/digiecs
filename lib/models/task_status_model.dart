import 'dart:convert';

class TaskStatus {
  final int pending;
  final int expired;
  final int total;
  final int completed;
  final int due;

  TaskStatus({
    required this.pending,
    required this.expired,
    required this.total,
    required this.completed,
    required this.due,
  });

  /// Correct `fromJson` to accept a `Map<String, dynamic>`
  factory TaskStatus.fromJson(Map<String, dynamic> json) {
    return TaskStatus(
      pending: json['pending'] ?? 0,
      expired: json['expired'] ?? 0,
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
      due: json['due'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "pending": pending,
      "expired": expired,
      "total": total,
      "completed": completed,
    };
  }

  String toJson() => json.encode(toMap());

  /// Convert List of JSON objects to List<TaskStatus>
  static List<TaskStatus> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => TaskStatus.fromJson(json)).toList();
  }
}
