class Role {
  final int roleID;
  final String roleName;

  Role({required this.roleID, required this.roleName});

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      roleID: json['roleID'],
      roleName: json['roleName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roleID': roleID,
      'roleName': roleName,
    };
  }
}