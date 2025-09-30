class AssignTaskResponse {
  final String message;

  AssignTaskResponse({required this.message});

  // Factory method to create a TaskResponse from JSON
  factory AssignTaskResponse.fromJson(Map<String, dynamic> json) {
    return AssignTaskResponse(
      message: json['message'],
    );
  }
}
