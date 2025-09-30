class TaskSubmitByUser {
  final int taskId;
  final String remark;

  TaskSubmitByUser({
    required this.taskId,
    required this.remark,

  });
  Map<String, dynamic> toJson() {
    return {
      "taskId": taskId,
      "remark": remark,

    };
  }
}
