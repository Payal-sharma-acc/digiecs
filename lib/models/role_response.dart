import 'package:digicode/models/role.dart';

class RoleResponse {
  final String message;
  final List<Role> roles;

  RoleResponse({required this.message, required this.roles});

  factory RoleResponse.fromJson(Map<String, dynamic> json) {
    return RoleResponse(
      message: json['message'],
      roles: (json['roles'] as List)
          .map((roleJson) => Role.fromJson(roleJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'roles': roles.map((role) => role.toJson()).toList(),
    };
  }
}