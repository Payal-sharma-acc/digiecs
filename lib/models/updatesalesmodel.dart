import 'dart:convert';

class Updatesalesmodel {
  final List<Lead> totalLeads;

  Updatesalesmodel({required this.totalLeads});

  factory Updatesalesmodel.fromJson(Map<String, dynamic> json) {
    return Updatesalesmodel(
      totalLeads: List<Lead>.from(
        json['totalLeads'].map((x) => Lead.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'totalLeads': totalLeads.map((x) => x.toJson()).toList(),
      };

  static Updatesalesmodel fromJsonString(String jsonString) {
    final decoded = jsonDecode(jsonString);
    return Updatesalesmodel.fromJson(decoded);
  }
}

class Lead {
  final int leadID;
  final String contactPerson;
  final String designation;
  final String mobileNumber;
  final String stage;
  final String assignTo;
  final String organizationName;
  final String websiteURL;
  final String address;
  final String emailID;
  // final DateTime createdAt;

  Lead({
    required this.leadID,
    required this.emailID,
    required this.contactPerson,
    required this.designation,
    required this.mobileNumber,
    required this.stage,
    required this.assignTo,
    required this.organizationName,
    required this.websiteURL,
    required this.address,
    // required this.createdAt,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      leadID: json['leadID'],
      emailID: json['emailID'],
      contactPerson: json['contactPerson'],
      designation: json['designation'],
      mobileNumber: json['mobileNumber'],
      stage: json['stage'],
      assignTo: json['assignTo'],
      organizationName: json['organizationName'],
      websiteURL: json['websiteURL'],
      address: json['address'],
      // createdAt: DateTime.parse(json['createdAt']),
    );
  }

  get emailId => null;

  Map<String, dynamic> toJson() {
    return {
      'leadID': leadID,
      'emailID': emailID,
      'contactPerson': contactPerson,
      'designation': designation,
      'mobileNumber': mobileNumber,
      'stage': stage,
      'assignTo': assignTo,
      'organizationName': organizationName,
      'websiteURL': websiteURL,
      'address': address,
      // 'createdAt': createdAt.toIso8601String(),
    };
  }
}
