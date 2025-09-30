class Userfetchmodel {
  final String userID;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String roleName;
  final String address;
  final bool deptHead;
  final List<String> departments;
  final bool salesTracking;

  Userfetchmodel({
    required this.userID,
    required this.name,
    required this.email,
    required this.phone,
    this.password,
    required this.roleName,
    required this.address,
    required this.deptHead,
    required this.departments,
    required this.salesTracking,
  });

  factory Userfetchmodel.fromJson(Map<String, dynamic> json) {
    return Userfetchmodel(
      userID: json['userID'] ?? '', // ✅ key must match backend
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      password: json['password'],
      roleName: json['roleName'] ?? '',
      address: json['address'] ?? '',
      deptHead: json['deptHead'] ?? false,
      departments: List<String>.from(json['departments'] ?? []),
      salesTracking: json['salesTracking'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userID': userID, // ✅ match backend
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'roleName': roleName,
      'address': address,
      'deptHead': deptHead,
      'departments': departments,
      'salesTracking': salesTracking,
    };
  }
}
