class Getuserlistmodel {
  final String userID;
  final String name;
  final String email;
  final String phone;
  final String roleName;
  final String address;
  final bool deptHead;
  final String deptName;
  final bool salesTracking;

  Getuserlistmodel({
    required this.userID,
    required this.name,
    required this.email,
    required this.phone,
    required this.roleName,
    required this.address,
    required this.deptHead,
    required this.deptName,
    required this.salesTracking,
  });

  factory Getuserlistmodel.fromJson(Map<String, dynamic> json) {
    return Getuserlistmodel(
      userID: json['userID'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      roleName: json['roleName'] as String,
      address: json['address'] as String,
      deptHead: json['deptHead'] as bool,
      deptName: json['deptName'] as String,
      salesTracking: json['salesTracking'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'name': name,
      'email': email,
      'phone': phone,
      'roleName': roleName,
      'address': address,
      'deptHead': deptHead,
      'deptName': deptName,
      'salesTracking': salesTracking,
    };
  }
}
