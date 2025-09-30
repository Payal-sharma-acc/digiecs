import 'package:digicode/models/all_task.dart';
import 'package:digicode/models/user_task_model.dart';

class ActionModel {
  final int approvalId;
  final String userId;
  final int taskId;
  final String remark;
  final String status;
  final DateTime requestDate;
  final UserTask? userTask;

  ActionModel({
    required this.approvalId,
    required this.userId,
    required this.taskId,
    required this.remark,
    required this.status,
    required this.requestDate,
    this.userTask,
  });

  factory ActionModel.fromJson(Map<String, dynamic> json) {
    return ActionModel(
      approvalId: json['approvalId'] ?? 0,
      userId: json['userId'] ?? '',
      taskId: json['taskId'] ?? 0,
      remark: json['remark'] ?? '',
      status: json['status'] ?? '',
      requestDate: json['requestDate'] != null
          ? DateTime.parse(json['requestDate'])
          : DateTime.now(),
      userTask: json['userTask'] != null
          ? UserTask.fromMap(json['userTask'])
          : null,
    );
  }

  AllTask toAllTask() {
    return AllTask(
      taskID: taskId,
      userID: userId,
      taskName: userTask?.userTaskName ?? '',
      name: userTask?.deptName ?? '',
      description: remark,
      createDate: requestDate,
      targetDate: requestDate,
      dueDate: requestDate,
      endDate: null,
      departments:  [],
      assignedBy: userTask?.assignedBy ?? '', 
      remark: remark,
    );
  }
}
