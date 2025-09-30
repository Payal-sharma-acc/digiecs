class ForgotPwdApi {
  final String message;


  ForgotPwdApi({required this.message});

  factory ForgotPwdApi.fromJson(Map<String, dynamic> json) {
    return ForgotPwdApi(
      message: json["message"] ?? ""
    );
  }

  /// Convert `LoginApi` object to JSON
  Map<String, dynamic> toJson() {
    return {
      "message": message

    };
  }
}

