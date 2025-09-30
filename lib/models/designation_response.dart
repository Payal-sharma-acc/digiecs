class DesignationResponse {
  final bool success;
  final String message;
  final DesignationData data;

  DesignationResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory DesignationResponse.fromJson(Map<String, dynamic> json) {
    return DesignationResponse(
      success: json['success'],
      message: json['message'],
      data: DesignationData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class DesignationData {
  final int roleID;
  final String roleName;

  DesignationData({
    required this.roleID,
    required this.roleName,
  });

  factory DesignationData.fromJson(Map<String, dynamic> json) {
    return DesignationData(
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
