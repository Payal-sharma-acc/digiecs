class ChangePwdResponse {
  final String message;

  ChangePwdResponse({required this.message});


  factory ChangePwdResponse.fromJson(Map<String, dynamic> json) {
    return ChangePwdResponse(
      message: json['message'],
    );
  }
}
