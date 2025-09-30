import 'package:flutter/src/material/dropdown.dart';

class User {
  final String userID;
  final String name;
  final String email;
  final String phone;
  final String? password;
  final String roleName;
  final String address;
  final bool deptHead;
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
    required this.departments,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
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

  get userName => null;

  static map(DropdownMenuItem<String> Function(dynamic user) param0) {}
}
