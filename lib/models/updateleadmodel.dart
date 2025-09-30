

class Updateleadmodel {
  
 
  final int  leadID;
  final String emailID;
  final String contactPerson;
  final String designation;
  final String mobileNumber;
  final String stage;
  final String assignTo;
  final String organizationName;
  final String websiteURL;
  final String address;
   
 
  Updateleadmodel({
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
      
  });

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
        
     
    };
  }

  factory Updateleadmodel.fromJson(Map<String, dynamic> json) {
    return Updateleadmodel(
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
    
      
    );
  }
}
