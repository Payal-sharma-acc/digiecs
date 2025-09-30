
// models/notification_model.dart


class NotificationModel {
  final int notificationID;
  final String userID;
  final String title;
  final String body;
  final String data;
  final String type;
  final DateTime createdAt;

  NotificationModel({
    required this.notificationID,
    required this.userID,
    required this.title,
    required this.body,
    required this.data,
    required this.type,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      notificationID: json['notificationID'],
      userID: json['userID'],
      title: json['title'],
      body: json['body'],
      data: json['data'],

      type: json['type'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notificationID': notificationID,
      'userID': userID,
      'title': title,
      'body': body,
      'data': data,
      'type': type,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class NotificationData {
  final String taskId;
  final String taskName;
  final String type;

  NotificationData({
    required this.taskId,
    required this.taskName,
    required this.type,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      taskId: json['taskId'],
      taskName: json['taskName'],
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taskId': taskId,
      'taskName': taskName,
      'type': type,
    };
  }
}
