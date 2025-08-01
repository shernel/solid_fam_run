class ScanRecord {
  final int? rowId;
  final String? registrationID;
  final String? bibbNo;
  final String? name;
  final String? email;
  final String? gender;
  final int? age;
  final String? phone;
  final String? shirtSize;
  final String? category;
  final String? department;
  final String? ministry;
  final String? amount;
  final String? paymentStatus;
  final String? claimedStatus;
  final DateTime? claimedDate;
  
  ScanRecord({
    this.rowId,
    this.registrationID,
    this.bibbNo,
    this.name,
    this.email,
    this.gender,
    this.age,
    this.phone,
    this.shirtSize,
    this.category,
    this.department,
    this.ministry,
    this.amount,
    this.paymentStatus,
    this.claimedStatus,
    this.claimedDate
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'RegistrationID': registrationID,
      'BibbNo': bibbNo,
      'Name': name,
      'Email': email,
      'Gender': gender,
      'Age': age,
      'Phone': phone,
      'ShirtSize': shirtSize,
      'Category': category,
      'Department': department,
      'Ministry': ministry,
      'Amount': amount,
      'PaymentStatus': paymentStatus,
      'ClaimedStatus': claimedStatus,
      'ClaimedDate': claimedDate?.toIso8601String()
    };
    if (rowId != null) {
      map['RowID'] = rowId;
    }
    return map;
  }

  factory ScanRecord.fromMap(Map<String, dynamic> map) {
    return ScanRecord(
      rowId: map['RowID'],
      registrationID : map['RegistrationID'],
      bibbNo : map['BibbNo'],
      name : map['Name'],
      email : map['Email'],
      gender : map['Gender'],
      age : map['Age'],
      phone : map['Phone'],
      shirtSize : map['ShirtSize'],
      category : map['Category'],
      department : map['Department'],
      ministry : map['Ministry'],
      amount : (map['Amount'] as num?)?.toString(),
      paymentStatus : map['PaymentStatus'],
      claimedStatus : map['ClaimedStatus'],
      claimedDate: map['ClaimedDate'] != null? DateTime.parse(map['ClaimedDate']): null,
    );
  }

  ScanRecord copyWith({
    int? rowId,
    String? registrationID,
    String? bibbNo,
    String? name,
    String? email,
    String? gender,
    int? age,
    String? phone,
    String? shirtSize,
    String? category,
    String? department,
    String? ministry,
    String? amount,
    String? paymentStatus,
    String? claimedStatus,
    DateTime? claimedDate
  }) {
    return ScanRecord(
      rowId: rowId ?? this.rowId,
      registrationID: registrationID ?? this.registrationID,
      bibbNo: bibbNo ?? this.bibbNo,
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      phone: phone ?? this.phone,
      shirtSize: shirtSize ?? this.shirtSize,
      category: category ?? this.category,
      department: department ?? this.department,
      ministry: ministry ?? this.ministry,
      amount: amount ?? this.amount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      claimedStatus: claimedStatus ?? this.claimedStatus,
      claimedDate: claimedDate ?? this.claimedDate,
    );
  }

  @override
  String toString() {
    return 'ScanRecord{rowId: $rowId, registrationId: $registrationID}';
  }
}
