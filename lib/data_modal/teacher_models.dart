import 'dart:core';

class TeacherModel {
  final int? teacherId;
  final String? teacherCode;
  final String? title;
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? dob;
  final String? gender;
  final String? bloodGroup;
  final String? maritalStatus;
  final String? nationality;
  final String? fatherName;
  final String? motherName;
  final String? contact;
  final String? highestDegree;
  final String? specialization;
  final String? teachingExperience;
  final String? skills;
  final String? majorSubject;
  final String? minorSubject;
  final String? disabled;
  final String? allergic;
  final String? anyMeditationRegularly;
  final int? basicSalary;
  final int? allowance;
  final int? classId;
  final int? sectionId;
  final String? className;
  final String? sectionName;
  final String? bankName;
  final int? accountNumber;
  final int? monthlyPaidLeaveQuota;
  final bool? active;
  final String? status;
  final String? email;
  final String? password;
  final List<String>? roles;
  final String? ifscCode;

  TeacherModel({
    this.teacherId,
    this.teacherCode,
    this.title,
    this.firstName,
    this.middleName,
    this.lastName,
    this.dob,
    this.gender,
    this.bloodGroup,
    this.maritalStatus,
    this.nationality,
    this.fatherName,
    this.motherName,
    this.contact,
    this.highestDegree,
    this.specialization,
    this.teachingExperience,
    this.skills,
    this.majorSubject,
    this.minorSubject,
    this.disabled,
    this.allergic,
    this.anyMeditationRegularly,
    this.basicSalary,
    this.allowance,
    this.classId,
    this.sectionId,
    this.className,
    this.sectionName,
    this.bankName,
    this.accountNumber,
    this.monthlyPaidLeaveQuota,
    this.active,
    this.status,
    this.email,
    this.password,
    this.roles,
    this.ifscCode,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      teacherId: json['teacherId'],
      teacherCode: json['teacherCode'],
      title: json['title'],
      firstName: json['firstName'],
      middleName: json['middleName'],
      lastName: json['lastName'],
      dob: json['dob'],
      gender: json['gender'],
      bloodGroup: json['bloodGroup'],
      maritalStatus: json['maritalStatus'],
      nationality: json['nationality'],
      fatherName: json['fatherName'],
      motherName: json['motherName'],
      contact: json['contact'],
      highestDegree: json['highestDegree'],
      specialization: json['specialization'],
      teachingExperience: json['teachingExperience'],
      skills: json['skills'],
      majorSubject: json['majorSubject'],
      minorSubject: json['minorSubject'],
      disabled: json['disabled'],
      allergic: json['allergic'],
      anyMeditationRegularly: json['anyMeditationRegularly'],
      basicSalary: json['basicSalary']?.toInt(),
      allowance: json['allowance']?.toInt(),
      classId: json['classId'],
      sectionId: json['sectionId'],
      className: json['className'],
      sectionName: json['sectionName'],
      bankName: json['bankName'],
      accountNumber: json['accountNumber'],
      monthlyPaidLeaveQuota: json['monthlyPaidLeaveQuota'],
      active: json['active'],
      status: json['status'],
      email: json['email'],
      password: json['password'],
      roles: json['roles'] != null ? List<String>.from(json['roles']) : null,
      ifscCode: json['ifscCode'],
    );
  }

  String get teacherName {
    final nameParts = <String>[];
    if (firstName != null && firstName!.isNotEmpty) nameParts.add(firstName!);
    if (middleName != null && middleName!.isNotEmpty) nameParts.add(middleName!);
    if (lastName != null && lastName!.isNotEmpty) nameParts.add(lastName!);
    return nameParts.join(' ');
  }

  Map<String, dynamic> toJson() {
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

  Map<String, dynamic> toSaveJson() {
    return {
      "teacherId": 0,
      "teacherCode": "",
      'title': title ?? '',
      'firstName': firstName ?? '',
      'middleName': middleName ?? '',
      'lastName': lastName ?? '',
      'dob': dob ?? '',
      'gender': gender ?? '',
      'bloodGroup': bloodGroup ?? '',
      'maritalStatus': maritalStatus ?? '',
      'nationality': nationality ?? '',
      'fatherName': fatherName ?? '',
      'motherName': motherName ?? '',
      'contact': contact ?? '',
      'highestDegree': highestDegree ?? '',
      'specialization': specialization ?? '',
      'teachingExperience': teachingExperience ?? '',
      'skills': skills ?? '',
      'majorSubject': majorSubject ?? '',
      'minorSubject': minorSubject ?? '',
      'disabled': disabled ?? '',
      'allergic': allergic ?? '',
      'anyMeditationRegularly': anyMeditationRegularly ?? '',
      'basicSalary': basicSalary ?? 0,
      'allowance': allowance ?? 0,
      'classId': classId ?? 0,
      'sectionId': sectionId ?? 0,
      'className': className ?? '',
      'sectionName': sectionName ?? '',
      'bankName': bankName ?? '',
      'accountNumber': accountNumber ?? 0,
      'monthlyPaidLeaveQuota': monthlyPaidLeaveQuota ?? 0,
      'active': active ?? true,
      'status': status ?? '',
      'email': email ?? '',
      'password': password ?? '',
      'roles': roles ?? ['TEACHER'],
      'ifscCode': ifscCode ?? '',
    };
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      'teacherId': teacherId ?? 0,
      'teacherCode': teacherCode ?? '',
      'title': title ?? '',
      'firstName': firstName ?? '',
      'middleName': middleName ?? '',
      'lastName': lastName ?? '',
      'dob': dob ?? '',
      'gender': gender ?? '',
      'bloodGroup': bloodGroup ?? '',
      'maritalStatus': maritalStatus ?? '',
      'nationality': nationality ?? '',
      'fatherName': fatherName ?? '',
      'motherName': motherName ?? '',
      'contact': contact ?? '',
      'highestDegree': highestDegree ?? '',
      'specialization': specialization ?? '',
      'teachingExperience': teachingExperience ?? '',
      'skills': skills ?? '',
      'majorSubject': majorSubject ?? '',
      'minorSubject': minorSubject ?? '',
      'disabled': disabled ?? '',
      'allergic': allergic ?? '',
      'anyMeditationRegularly': anyMeditationRegularly ?? '',
      'basicSalary': basicSalary ?? 0,
      'allowance': allowance ?? 0,
      'classId': classId ?? 0,
      'sectionId': sectionId ?? 0,
      'className': className ?? '',
      'sectionName': sectionName ?? '',
      'bankName': bankName ?? '',
      'accountNumber': accountNumber ?? 0,
      'monthlyPaidLeaveQuota': monthlyPaidLeaveQuota ?? 0,
      'active': active ?? true,
      'status': status ?? '',
      'email': email ?? '',
      'password': password ?? '',
      'roles': roles ?? ['TEACHER'],
      'ifscCode': ifscCode ?? '',
    };
  }

  // Helper getters
  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();
  String get displayName => '${title ?? ''} ${fullName}'.trim();
  String get initials {
    final firstInitial = firstName?.isNotEmpty == true ? firstName!.substring(0, 1).toUpperCase() : '';
    final lastInitial = lastName?.isNotEmpty == true ? lastName!.substring(0, 1).toUpperCase() : '';
    return '$firstInitial$lastInitial';
  }
  String get roleDisplay => roles?.join(', ') ?? 'Teacher';

  int get totalSalary => (basicSalary ?? 0) + (allowance ?? 0);
}

class TeacherResponse {
  final List<TeacherModel> data;
  final String message;
  final int status;

  TeacherResponse({
    required this.data,
    required this.message,
    required this.status,
  });

  factory TeacherResponse.fromJson(Map<String, dynamic> json) {
    return TeacherResponse(
      data:
          (json['data'] as List<dynamic>?)
              ?.map((item) => TeacherModel.fromJson(item))
              .toList() ??
          [],
      message: json['message'] ?? '',
      status: json['status'] ?? 0,
    );
  }
}

class TeacherFormData {
  int teacherId;
  String teacherCode;
  String title;
  String firstName;
  String middleName;
  String lastName;
  String dob;
  String gender;
  String bloodGroup;
  String maritalStatus;
  String nationality;
  String fatherName;
  String motherName;
  String contact;
  String highestDegree;
  String specialization;
  String teachingExperience;
  String skills;
  String majorSubject;
  String minorSubject;
  String disabled;
  String allergic;
  String anyMeditationRegularly;
  int basicSalary;
  int allowance;
  int classId;
  int sectionId;
  String className;
  String sectionName;
  String bankName;
  int accountNumber;
  int monthlyPaidLeaveQuota;
  bool active;
  String status;
  String email;
  String password;
  List<String> roles;
  String ifscCode;

  TeacherFormData({
    this.teacherId = 0,
    this.teacherCode = '',
    this.title = '',
    this.firstName = '',
    this.middleName = '',
    this.lastName = '',
    this.dob = '',
    this.gender = '',
    this.bloodGroup = '',
    this.maritalStatus = '',
    this.nationality = '',
    this.fatherName = '',
    this.motherName = '',
    this.contact = '',
    this.highestDegree = '',
    this.specialization = '',
    this.teachingExperience = '',
    this.skills = '',
    this.majorSubject = '',
    this.minorSubject = '',
    this.disabled = '',
    this.allergic = '',
    this.anyMeditationRegularly = '',
    this.basicSalary = 0,
    this.allowance = 0,
    this.classId = 0,
    this.sectionId = 0,
    this.className = '',
    this.sectionName = '',
    this.bankName = '',
    this.accountNumber = 0,
    this.monthlyPaidLeaveQuota = 0,
    this.active = true,
    this.status = '',
    this.email = '',
    this.password = '',
    this.roles = const ['TEACHER'],
    this.ifscCode = '',
  });

  void clear() {
    teacherId = 0;
    teacherCode = '';
    title = '';
    firstName = '';
    middleName = '';
    lastName = '';
    dob = '';
    gender = '';
    bloodGroup = '';
    maritalStatus = '';
    nationality = '';
    fatherName = '';
    motherName = '';
    contact = '';
    highestDegree = '';
    specialization = '';
    teachingExperience = '';
    skills = '';
    majorSubject = '';
    minorSubject = '';
    disabled = '';
    allergic = '';
    anyMeditationRegularly = '';
    basicSalary = 0;
    allowance = 0;
    classId = 0;
    sectionId = 0;
    className = '';
    sectionName = '';
    bankName = '';
    accountNumber = 0;
    monthlyPaidLeaveQuota = 0;
    active = true;
    status = '';
    email = '';
    password = '';
    roles = ['TEACHER'];
    ifscCode = '';
  }

  TeacherModel toTeacherModel() {
    return TeacherModel(
      teacherId: teacherId,
      teacherCode: teacherCode,
      title: title,
      firstName: firstName,
      middleName: middleName,
      lastName: lastName,
      dob: dob,
      gender: gender,
      bloodGroup: bloodGroup,
      maritalStatus: maritalStatus,
      nationality: nationality,
      fatherName: fatherName,
      motherName: motherName,
      contact: contact,
      highestDegree: highestDegree,
      specialization: specialization,
      teachingExperience: teachingExperience,
      skills: skills,
      majorSubject: majorSubject,
      minorSubject: minorSubject,
      disabled: disabled,
      allergic: allergic,
      anyMeditationRegularly: anyMeditationRegularly,
      basicSalary: basicSalary,
      allowance: allowance,
      classId: classId,
      sectionId: sectionId,
      className: className,
      sectionName: sectionName,
      bankName: bankName,
      accountNumber: accountNumber,
      monthlyPaidLeaveQuota: monthlyPaidLeaveQuota,
      active: active,
      status: status,
      email: email,
      password: password,
      roles: roles,
      ifscCode: ifscCode,
    );
  }
}
