class StudentRecordModel {
  final int studentId;
  final String studentCode;
  final String academicYear;
  final String admissionNumber;
  final String firstName;
  final String lastName;
  final String gender;
  final String dob;
  final String aadharNumber;
  final int classId;
  final int sectionId;
  final String? className;
  final String? sectionName;
  final String? group;
  final int rollNo;
  final bool isActive;
  final String admissionDate;
  final String mobileNumber;
  final String currentStreet;
  final String currentCity;
  final String currentState;
  final String currentPincode;
  final String currentCountry;
  final String permanentStreet;
  final String permanentCity;
  final String permanentState;
  final String permanentPincode;
  final String permanentCountry;
  final bool sameAsCurrentAddress;
  final String bloodGroup;
  final String fatherName;
  final String fatherOccupation;
  final String fatherIncome;
  final String fatherContact;
  final String motherName;
  final String motherOccupation;
  final String motherIncome;
  final String motherContact;
  final String guardianContact;
  final String guardianName;
  final String guardianAddress;
  final String previousSchool;
  final String previousGrade;
  final bool disabled;
  final String allergicToSomething;
  final String anyMeditationRegularly;
  final int transportId;
  final int? busId;
  final String? busNo;
  final String? driverName;
  final String? driverContact;
  final bool transportRequired;
  final String transportRoute;
  final double amount;
  final bool hostelRequired;
  final double? hostelFees;
  final String religion;
  final String email;
  final String password;
  final String roles;

  StudentRecordModel({
    required this.studentId,
    required this.studentCode,
    required this.academicYear,
    required this.admissionNumber,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dob,
    required this.aadharNumber,
    required this.classId,
    required this.sectionId,
    this.className,
    this.sectionName,
    this.group,
    required this.rollNo,
    required this.isActive,
    required this.admissionDate,
    required this.mobileNumber,
    required this.currentStreet,
    required this.currentCity,
    required this.currentState,
    required this.currentPincode,
    required this.currentCountry,
    required this.permanentStreet,
    required this.permanentCity,
    required this.permanentState,
    required this.permanentPincode,
    required this.permanentCountry,
    required this.sameAsCurrentAddress,
    required this.bloodGroup,
    required this.fatherName,
    required this.fatherOccupation,
    required this.fatherIncome,
    required this.fatherContact,
    required this.motherName,
    required this.motherOccupation,
    required this.motherIncome,
    required this.motherContact,
    required this.guardianContact,
    required this.guardianName,
    required this.guardianAddress,
    required this.previousSchool,
    required this.previousGrade,
    required this.disabled,
    required this.allergicToSomething,
    required this.anyMeditationRegularly,
    required this.transportId,
    this.busId,
    this.busNo,
    this.driverName,
    this.driverContact,
    required this.transportRequired,
    required this.transportRoute,
    required this.amount,
    required this.hostelRequired,
    this.hostelFees,
    required this.religion,
    required this.email,
    required this.password,
    required this.roles,
  });

  factory StudentRecordModel.fromJson(Map<String, dynamic> json) {
    return StudentRecordModel(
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
      className: json['className'],
      sectionName: json['sectionName'],
      group: json['group'],
      rollNo: json['rollNo'] ?? 0,
      isActive: json['isActive'] ?? false,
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
      busId: json['busId'],
      busNo: json['busNo'],
      driverName: json['driverName'],
      driverContact: json['driverContact'],
      transportRequired: json['transportRequired'] ?? false,
      transportRoute: json['transportRoute'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      hostelRequired: json['hostelRequired'] ?? false,
      hostelFees: json['hostelFees']?.toDouble(),
      religion: json['religion'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      roles: json['roles'] ?? '',
    );
  }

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

  // Computed properties
  String get fullName => '$firstName $lastName';
  String get displayName =>
      fullName.trim().isEmpty ? 'Unknown Student' : fullName;
  String get classSectionDisplay =>
      '${className ?? 'N/A'} - ${sectionName ?? 'N/A'}';
  String get addressDisplay =>
      '$currentStreet, $currentCity, $currentState $currentPincode';
  String get fatherInfo => fatherName.isNotEmpty
      ? '$fatherName (${fatherOccupation.isNotEmpty ? fatherOccupation : 'N/A'})'
      : 'N/A';
  String get motherInfo => motherName.isNotEmpty
      ? '$motherName (${motherOccupation.isNotEmpty ? motherOccupation : 'N/A'})'
      : 'N/A';
  String get transportInfo => transportRequired
      ? 'Route: $transportRoute (₹${amount.toStringAsFixed(0)})'
      : 'Not Required';
  String get hostelInfo => hostelRequired
      ? 'Required (₹${hostelFees?.toStringAsFixed(0) ?? 'N/A'})'
      : 'Not Required';
  String get ageDisplay {
    if (dob.isEmpty) return 'N/A';
    try {
      final birthDate = DateTime.parse(dob);
      final now = DateTime.now();
      int age = now.year - birthDate.year;
      if (now.month < birthDate.month ||
          (now.month == birthDate.month && now.day < birthDate.day)) {
        age--;
      }
      return '$age years';
    } catch (e) {
      return 'N/A';
    }
  }
}

class StudentRecordResponse {
  final List<StudentRecordModel> students;
  final String message;
  final int status;

  StudentRecordResponse({
    required this.students,
    required this.message,
    required this.status,
  });

  factory StudentRecordResponse.fromJson(Map<String, dynamic> json) {
    return StudentRecordResponse(
      students:
          (json['data'] as List<dynamic>?)
              ?.map((item) => StudentRecordModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}
