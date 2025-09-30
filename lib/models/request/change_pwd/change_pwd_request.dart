class ChangePwdRequest {
  final String email;
  final String oldPassword;
  final String newPassword;

  ChangePwdRequest({
    required this.email,
    required this.oldPassword,
    required this.newPassword,
  });

  // Convert Task object to JSON
  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "oldPassword": oldPassword,
      "newPassword": newPassword,
    };
  }
}
