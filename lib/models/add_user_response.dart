class AddUserResponse {
  final String message;

  AddUserResponse({required this.message});

  // Factory method to create a TaskResponse from JSON
  factory AddUserResponse.fromJson(Map<String, dynamic> json) {
    return AddUserResponse(
      message: json['message'],
    );
  }
}


