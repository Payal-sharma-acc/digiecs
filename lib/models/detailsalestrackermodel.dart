class Lead {
  final int leadRecordID;
  final int leadID;
  final String organizationName;
  final String description;
  final String type;
  final double amount;
  final String stage;
  final DateTime createdAt;


  Lead({
    required this.leadRecordID,
    required this.leadID,
    required this.organizationName,
    required this.description,
    required this.type,
    required this.amount,
    required this.stage,
    required this.createdAt,
    
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      leadRecordID: json['leadRecordID'] ?? 0,
      leadID: json['leadID'] ?? 0,
      organizationName: json['organizationName'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      stage: json['stage'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      
    
    );
  }
}
