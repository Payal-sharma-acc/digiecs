class AddUserRequest {
  final String userID;
  final String name;
  final String email;
  final String phone;
  final String password;
  final int roleID;
  final String address;
  final bool deptHead;
  final List<String> departments;
final bool salesTracking;

  AddUserRequest({
    required this.userID,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.roleID,
    required this.address,
    required this.deptHead,
    required this.departments,
    required this.salesTracking,
  });

  factory AddUserRequest.fromJson(Map<String, dynamic> json) {
    return AddUserRequest(
      userID: json['userID'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      roleID: json['roleID'],
      address: json['address'],
      deptHead: json['deptHead'],
      departments: List<String>.from(json['departments']),
      salesTracking: json['salesTracking'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userID': userID,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'roleID': roleID,
      'address': address,
      'deptHead': deptHead,
      'departments': departments,
      'salesTracking': salesTracking,
    };
  }
}
