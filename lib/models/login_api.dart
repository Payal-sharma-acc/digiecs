class LoginApi {
  final String message;
  final User user;
  final String token;

  LoginApi({required this.message, required this.user, required this.token});

  factory LoginApi.fromJson(Map<String, dynamic> json) {
    return LoginApi(
      message: json["message"] ?? "",
      user: User.fromJson(json["user"]),
      token: json["token"] ?? "",
    );
  }

  /// Convert `LoginApi` object to JSON
  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "user": user.toJson(), // Convert nested User object
      "token": token,
    };
  }
}

class User {
  final String userID;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String roleName;
  final String address;
  final bool deptHead;
  final bool salesTracking;
  final List<String> departments;

  User({
    required this.userID,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    required this.roleName,
    required this.address,
    required this.deptHead,
    required this.salesTracking,
    required this.departments,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userID: json['userID'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      password: json['password'],
      roleName: json['roleName'] ?? '',
      address: json['address'] ?? '',
      deptHead: json['deptHead'] ?? false,
      salesTracking: json['salesTracking'] ?? false,
      departments: List<String>.from(json['departments'] ?? []),
    );
  }

  /// Convert `User` object to JSON
  Map<String, dynamic> toJson() {
    return {
      "userID": userID,
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
      "roleName": roleName,
      "address": address,
      "deptHead": deptHead,
      "salesTracking": salesTracking,
      "departments": departments,
    };
  }
}
