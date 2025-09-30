class AddDepartmentResponse {
  final String message;

  AddDepartmentResponse({required this.message});

  factory AddDepartmentResponse.fromJson(Map<String, dynamic> json) {
    return AddDepartmentResponse(
      message: json['message'],
    );
  }
}
