import 'dart:convert';

class Department {
  final int deptID;
  final String deptName;

  Department({
    required this.deptID,
    required this.deptName,
  });

  factory Department.fromJson(String source) => Department.fromMap(json.decode(source));

  factory Department.fromMap(Map<String, dynamic> json) {
    return Department(
      deptID: json['deptID'] ?? 0,
      deptName: json['deptName']?.toString() ?? '',  
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "deptID": deptID,
      "deptName": deptName,
    };
  }

  String toJson() => json.encode(toMap());

  static List<Department> fromJsonList(String source) {
    List<dynamic> jsonList = json.decode(source);
    return jsonList.map((json) => Department.fromMap(json)).toList();
  }
}
