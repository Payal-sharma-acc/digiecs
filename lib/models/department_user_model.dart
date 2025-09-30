// user_model.dart
class DepartmentUser {
  String userID;
  String name;
  String email;
  String phone;
  String? password;
  String roleName;
  String address;
  bool deptHead;
  List<String> departments;

  DepartmentUser({
    required this.userID,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    required this.roleName,
    required this.address,
    required this.deptHead,
    required this.departments,
  });

  // Factory constructor to create a User object from JSON
  factory DepartmentUser.fromJson(Map<String, dynamic> json) {
    return DepartmentUser(
      userID: json['userID'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      roleName: json['roleName'],
      address: json['address'],
      deptHead: json['deptHead'],
      departments: List<String>.from(json['departments']),
    );
  }

  // Method to convert User object to JSON
  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'roleName': roleName,
      'address': address,
      'deptHead': deptHead,
      'departments': departments,
    };
  }
}
