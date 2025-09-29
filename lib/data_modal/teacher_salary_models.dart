class TeacherSalaryModel {
  final int teacherId;
  final String teacherCode;
  final String title;
  final String firstName;
  final String middleName;
  final String lastName;
  final String dob;
  final String gender;
  final String bloodGroup;
  final String maritalStatus;
  final String nationality;
  final String fatherName;
  final String motherName;
  final String contact;
  final String highestDegree;
  final String specialization;
  final String teachingExperience;
  final String skills;
  final String majorSubject;
  final String minorSubject;
  final String disabled;
  final String allergic;
  final String anyMeditationRegularly;
  final double basicSalary;
  final double allowance;
  final int? classId;
  final int? sectionId;
  final String? className;
  final String? sectionName;
  final String bankName;
  final int accountNumber;
  final int? monthlyPaidLeaveQuota;
  final bool? active;
  final String? status;
  final String email;
  final String password;
  final List<String> roles;
  final String ifscCode;

  TeacherSalaryModel({
    required this.teacherId,
    required this.teacherCode,
    required this.title,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.dob,
    required this.gender,
    required this.bloodGroup,
    required this.maritalStatus,
    required this.nationality,
    required this.fatherName,
    required this.motherName,
    required this.contact,
    required this.highestDegree,
    required this.specialization,
    required this.teachingExperience,
    required this.skills,
    required this.majorSubject,
    required this.minorSubject,
    required this.disabled,
    required this.allergic,
    required this.anyMeditationRegularly,
    required this.basicSalary,
    required this.allowance,
    this.classId,
    this.sectionId,
    this.className,
    this.sectionName,
    required this.bankName,
    required this.accountNumber,
    this.monthlyPaidLeaveQuota,
    this.active,
    this.status,
    required this.email,
    required this.password,
    required this.roles,
    required this.ifscCode,
  });

  factory TeacherSalaryModel.fromMap(Map<String, dynamic> map) {
    return TeacherSalaryModel(
      teacherId: map['teacherId'] ?? 0,
      teacherCode: map['teacherCode'] ?? '',
      title: map['title'] ?? '',
      firstName: map['firstName'] ?? '',
      middleName: map['middleName'] ?? '',
      lastName: map['lastName'] ?? '',
      dob: map['dob'] ?? '',
      gender: map['gender'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      maritalStatus: map['maritalStatus'] ?? '',
      nationality: map['nationality'] ?? '',
      fatherName: map['fatherName'] ?? '',
      motherName: map['motherName'] ?? '',
      contact: map['contact'] ?? '',
      highestDegree: map['highestDegree'] ?? '',
      specialization: map['specialization'] ?? '',
      teachingExperience: map['teachingExperience'] ?? '',
      skills: map['skills'] ?? '',
      majorSubject: map['majorSubject'] ?? '',
      minorSubject: map['minorSubject'] ?? '',
      disabled: map['disabled'] ?? '',
      allergic: map['allergic'] ?? '',
      anyMeditationRegularly: map['anyMeditationRegularly'] ?? '',
      basicSalary: (map['basicSalary'] ?? 0.0).toDouble(),
      allowance: (map['allowance'] ?? 0.0).toDouble(),
      classId: map['classId'],
      sectionId: map['sectionId'],
      className: map['className'],
      sectionName: map['sectionName'],
      bankName: map['bankName'] ?? '',
      accountNumber: map['accountNumber'] ?? 0,
      monthlyPaidLeaveQuota: map['monthlyPaidLeaveQuota'],
      active: map['active'],
      status: map['status'],
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      roles: List<String>.from(map['roles'] ?? []),
      ifscCode: map['ifscCode'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'teacherId': teacherId,
      'teacherCode': teacherCode,
      'title': title,
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'dob': dob,
      'gender': gender,
      'bloodGroup': bloodGroup,
      'maritalStatus': maritalStatus,
      'nationality': nationality,
      'fatherName': fatherName,
      'motherName': motherName,
      'contact': contact,
      'highestDegree': highestDegree,
      'specialization': specialization,
      'teachingExperience': teachingExperience,
      'skills': skills,
      'majorSubject': majorSubject,
      'minorSubject': minorSubject,
      'disabled': disabled,
      'allergic': allergic,
      'anyMeditationRegularly': anyMeditationRegularly,
      'basicSalary': basicSalary,
      'allowance': allowance,
      'classId': classId,
      'sectionId': sectionId,
      'className': className,
      'sectionName': sectionName,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'monthlyPaidLeaveQuota': monthlyPaidLeaveQuota,
      'active': active,
      'status': status,
      'email': email,
      'password': password,
      'roles': roles,
      'ifscCode': ifscCode,
    };
  }

  // Helper methods
  String get fullName =>
      '$title $firstName ${middleName.isNotEmpty ? '$middleName ' : ''}$lastName';

  String get displayName => '$firstName $lastName';

  double get totalSalary => basicSalary + allowance;

  String get classSectionDisplay {
    if (className != null && sectionName != null) {
      return '$className - $sectionName';
    }
    return 'Not Assigned';
  }

  String get roleDisplay {
    if (roles.isNotEmpty) {
      return roles.join(', ');
    }
    return 'Teacher';
  }

  String get experienceDisplay {
    if (teachingExperience.isNotEmpty) {
      return '$teachingExperience years';
    }
    return 'Not specified';
  }

  String get bankDetails =>
      '$bankName (****${accountNumber.toString().substring(accountNumber.toString().length - 4)})';

  bool get isClassTeacher => roles.contains('CLASSTEACHER');

  bool get isActive => active ?? false;
}

class TeacherSalaryResponse {
  final List<TeacherSalaryModel> data;
  final String message;
  final int status;

  TeacherSalaryResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory TeacherSalaryResponse.fromMap(Map<String, dynamic> map) {
    return TeacherSalaryResponse(
      data:
          (map['data'] as List<dynamic>?)
              ?.map((item) => TeacherSalaryModel.fromMap(item))
              .toList() ??
          [],
      message: map['message'] ?? '',
      status: map['status'] ?? 0,
    );
  }
}
