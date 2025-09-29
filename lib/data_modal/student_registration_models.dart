class ClassModel {
  final int classId;
  final String className;
  final bool isActive;

  ClassModel({
    required this.classId,
    required this.className,
    required this.isActive,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      classId: json['classId'] ?? 0,
      className: json['className'] ?? '',
      isActive: json['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'classId': classId, 'className': className, 'isActive': isActive};
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClassModel &&
        other.classId == classId &&
        other.className == className &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return classId.hashCode ^ className.hashCode ^ isActive.hashCode;
  }
}

class SectionModel {
  final int sectionId;
  final String sectionName;
  final bool isActive;
  final int classId;
  final String className;

  SectionModel({
    required this.sectionId,
    required this.sectionName,
    required this.isActive,
    required this.classId,
    required this.className,
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      sectionId: json['sectionId'] ?? 0,
      sectionName: json['sectionName'] ?? '',
      isActive: json['isActive'] ?? false,
      classId: json['classId'] ?? 0,
      className: json['className'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sectionId': sectionId,
      'sectionName': sectionName,
      'isActive': isActive,
      'classId': classId,
      'className': className,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SectionModel &&
        other.sectionId == sectionId &&
        other.sectionName == sectionName &&
        other.isActive == isActive &&
        other.classId == classId &&
        other.className == className;
  }

  @override
  int get hashCode {
    return sectionId.hashCode ^
        sectionName.hashCode ^
        isActive.hashCode ^
        classId.hashCode ^
        className.hashCode;
  }
}

class StreamModel {
  final int streamId;
  final String streamName;

  StreamModel({required this.streamId, required this.streamName});

  factory StreamModel.fromJson(Map<String, dynamic> json) {
    return StreamModel(
      streamId: json['streamId'] ?? 0,
      streamName: json['streamName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'streamId': streamId, 'streamName': streamName};
  }
}

class TransportModel {
  final int transportId;
  final String route;
  final double amount;
  final String? busNo;
  final String? driverName;
  final String? driverContact;

  TransportModel({
    required this.transportId,
    required this.route,
    required this.amount,
    this.busNo,
    this.driverName,
    this.driverContact,
  });

  factory TransportModel.fromJson(Map<String, dynamic> json) {
    return TransportModel(
      transportId: json['transportId'] ?? 0,
      route: json['route'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      busNo: json['busNo'],
      driverName: json['driverName'],
      driverContact: json['driverContact'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'transportId': transportId,
      'route': route,
      'amount': amount,
      'busNo': busNo,
      'driverName': driverName,
      'driverContact': driverContact,
    };
  }

  String get displayText => '$route - ₹${amount.toStringAsFixed(0)}';
}

class StudentRegistrationModel {
  int studentId;
  String studentCode;
  String academicYear;
  String admissionNumber;
  String firstName;
  String lastName;
  String gender;
  String dob;
  String aadharNumber;
  int classId;
  int sectionId;
  String className;
  String sectionName;
  String group;
  int rollNo;
  bool isActive;
  String admissionDate;
  String mobileNumber;
  String currentStreet;
  String currentCity;
  String currentState;
  String currentPincode;
  String currentCountry;
  String permanentStreet;
  String permanentCity;
  String permanentState;
  String permanentPincode;
  String permanentCountry;
  bool sameAsCurrentAddress;
  String bloodGroup;
  String fatherName;
  String fatherOccupation;
  String fatherIncome;
  String fatherContact;
  String motherName;
  String motherOccupation;
  String motherIncome;
  String motherContact;
  String guardianContact;
  String guardianName;
  String guardianAddress;
  String previousSchool;
  String previousGrade;
  bool disabled;
  String allergicToSomething;
  String anyMeditationRegularly;
  int transportId;
  int busId;
  String busNo;
  String driverName;
  String driverContact;
  bool transportRequired;
  String transportRoute;
  double amount;
  bool hostelRequired;
  double hostelFees;
  String religion;
  String email;
  String password;
  String roles;

  StudentRegistrationModel({
    this.studentId = 0,
    this.studentCode = '',
    this.academicYear = '',
    this.admissionNumber = '',
    this.firstName = '',
    this.lastName = '',
    this.gender = '',
    this.dob = '',
    this.aadharNumber = '',
    this.classId = 0,
    this.sectionId = 0,
    this.className = '',
    this.sectionName = '',
    this.group = '',
    this.rollNo = 0,
    this.isActive = true,
    this.admissionDate = '',
    this.mobileNumber = '',
    this.currentStreet = '',
    this.currentCity = '',
    this.currentState = '',
    this.currentPincode = '',
    this.currentCountry = '',
    this.permanentStreet = '',
    this.permanentCity = '',
    this.permanentState = '',
    this.permanentPincode = '',
    this.permanentCountry = '',
    this.sameAsCurrentAddress = false,
    this.bloodGroup = '',
    this.fatherName = '',
    this.fatherOccupation = '',
    this.fatherIncome = '',
    this.fatherContact = '',
    this.motherName = '',
    this.motherOccupation = '',
    this.motherIncome = '',
    this.motherContact = '',
    this.guardianContact = '',
    this.guardianName = '',
    this.guardianAddress = '',
    this.previousSchool = '',
    this.previousGrade = '',
    this.disabled = false,
    this.allergicToSomething = '',
    this.anyMeditationRegularly = '',
    this.transportId = 0,
    this.busId = 0,
    this.busNo = '',
    this.driverName = '',
    this.driverContact = '',
    this.transportRequired = false,
    this.transportRoute = '',
    this.amount = 0.0,
    this.hostelRequired = false,
    this.hostelFees = 0.0,
    this.religion = '',
    this.email = '',
    this.password = '',
    this.roles = 'STUDENT',
  });

  Map<String, dynamic> toJson() {
    return {
      'studentId': studentId,
      'studentCode': studentCode,
      'academicYear': academicYear,
      'admissionNumber': admissionNumber,
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'dob': dob,
      'aadharNumber': aadharNumber,
      'classId': classId,
      'sectionId': sectionId,
      'className': className,
      'sectionName': sectionName,
      'group': group,
      'rollNo': rollNo,
      'isActive': isActive,
      'admissionDate': admissionDate,
      'mobileNumber': mobileNumber,
      'currentStreet': currentStreet,
      'currentCity': currentCity,
      'currentState': currentState,
      'currentPincode': currentPincode,
      'currentCountry': currentCountry,
      'permanentStreet': permanentStreet,
      'permanentCity': permanentCity,
      'permanentState': permanentState,
      'permanentPincode': permanentPincode,
      'permanentCountry': permanentCountry,
      'sameAsCurrentAddress': sameAsCurrentAddress,
      'bloodGroup': bloodGroup,
      'fatherName': fatherName,
      'fatherOccupation': fatherOccupation,
      'fatherIncome': fatherIncome,
      'fatherContact': fatherContact,
      'motherName': motherName,
      'motherOccupation': motherOccupation,
      'motherIncome': motherIncome,
      'motherContact': motherContact,
      'guardianContact': guardianContact,
      'guardianName': guardianName,
      'guardianAddress': guardianAddress,
      'previousSchool': previousSchool,
      'previousGrade': previousGrade,
      'disabled': disabled,
      'allergicToSomething': allergicToSomething,
      'anyMeditationRegularly': anyMeditationRegularly,
      'transportId': transportId,
      'busId': busId,
      'busNo': busNo,
      'driverName': driverName,
      'driverContact': driverContact,
      'transportRequired': transportRequired,
      'transportRoute': transportRoute,
      'amount': amount,
      'hostelRequired': hostelRequired,
      'hostelFees': hostelFees,
      'religion': religion,
      'email': email,
      'password': password,
      'roles': roles,
    };
  }

  factory StudentRegistrationModel.fromJson(Map<String, dynamic> json) {
    return StudentRegistrationModel(
      studentId: json['studentId'] ?? 0,
      studentCode: json['studentCode'] ?? '',
      academicYear: json['academicYear'] ?? '',
      admissionNumber: json['admissionNumber'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      gender: json['gender'] ?? '',
      dob: json['dob'] ?? '',
      aadharNumber: json['aadharNumber'] ?? '',
      classId: json['classId'] ?? 0,
      sectionId: json['sectionId'] ?? 0,
      className: json['className'] ?? '',
      sectionName: json['sectionName'] ?? '',
      group: json['group'] ?? '',
      rollNo: json['rollNo'] ?? 0,
      isActive: json['isActive'] ?? true,
      admissionDate: json['admissionDate'] ?? '',
      mobileNumber: json['mobileNumber'] ?? '',
      currentStreet: json['currentStreet'] ?? '',
      currentCity: json['currentCity'] ?? '',
      currentState: json['currentState'] ?? '',
      currentPincode: json['currentPincode'] ?? '',
      currentCountry: json['currentCountry'] ?? '',
      permanentStreet: json['permanentStreet'] ?? '',
      permanentCity: json['permanentCity'] ?? '',
      permanentState: json['permanentState'] ?? '',
      permanentPincode: json['permanentPincode'] ?? '',
      permanentCountry: json['permanentCountry'] ?? '',
      sameAsCurrentAddress: json['sameAsCurrentAddress'] ?? false,
      bloodGroup: json['bloodGroup'] ?? '',
      fatherName: json['fatherName'] ?? '',
      fatherOccupation: json['fatherOccupation'] ?? '',
      fatherIncome: json['fatherIncome'] ?? '',
      fatherContact: json['fatherContact'] ?? '',
      motherName: json['motherName'] ?? '',
      motherOccupation: json['motherOccupation'] ?? '',
      motherIncome: json['motherIncome'] ?? '',
      motherContact: json['motherContact'] ?? '',
      guardianContact: json['guardianContact'] ?? '',
      guardianName: json['guardianName'] ?? '',
      guardianAddress: json['guardianAddress'] ?? '',
      previousSchool: json['previousSchool'] ?? '',
      previousGrade: json['previousGrade'] ?? '',
      disabled: json['disabled'] ?? false,
      allergicToSomething: json['allergicToSomething'] ?? '',
      anyMeditationRegularly: json['anyMeditationRegularly'] ?? '',
      transportId: json['transportId'] ?? 0,
      busId: json['busId'] ?? 0,
      busNo: json['busNo'] ?? '',
      driverName: json['driverName'] ?? '',
      driverContact: json['driverContact'] ?? '',
      transportRequired: json['transportRequired'] ?? false,
      transportRoute: json['transportRoute'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      hostelRequired: json['hostelRequired'] ?? false,
      hostelFees: (json['hostelFees'] ?? 0.0).toDouble(),
      religion: json['religion'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      roles: json['roles'] ?? 'STUDENT',
    );
  }

  // Helper methods
  String get fullName => '$firstName $lastName';
  String get currentAddress =>
      '$currentStreet, $currentCity, $currentState - $currentPincode';
  String get permanentAddress =>
      '$permanentStreet, $permanentCity, $permanentState - $permanentPincode';
  String get transportDisplay => transportRequired
      ? '$transportRoute - ₹${amount.toStringAsFixed(0)}'
      : 'Not Required';

  bool get isFormValid {
    return firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        gender.isNotEmpty &&
        dob.isNotEmpty &&
        classId > 0 &&
        sectionId > 0 &&
        mobileNumber.isNotEmpty &&
        fatherName.isNotEmpty &&
        fatherContact.isNotEmpty &&
        motherName.isNotEmpty &&
        motherContact.isNotEmpty;
  }
}
