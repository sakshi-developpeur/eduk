class StudentModel {
  int? studentId;
  String? studentCode;
  String? academicYear;
  String? admissionNumber;
  String? firstName;
  String? lastName;
  String? gender;
  String? dob;
  String? aadharNumber;
  int? classId;
  int? sectionId;
  String? className;
  String? sectionName;
  Null? group;
  int? rollNo;
  bool? isActive;
  String? admissionDate;
  String? mobileNumber;
  String? currentStreet;
  String? currentCity;
  String? currentState;
  String? currentPincode;
  String? currentCountry;
  String? permanentStreet;
  String? permanentCity;
  String? permanentState;
  String? permanentPincode;
  String? permanentCountry;
  bool? sameAsCurrentAddress;
  String? bloodGroup;
  String? fatherName;
  String? fatherOccupation;
  String? fatherIncome;
  String? fatherContact;
  String? motherName;
  String? motherOccupation;
  String? motherIncome;
  String? motherContact;
  String? guardianContact;
  String? guardianName;
  String? guardianAddress;
  String? previousSchool;
  String? previousGrade;
  bool? disabled;
  String? allergicToSomething;
  String? anyMeditationRegularly;
  int? transportId;
  int? busId;
  String? busNo;
  String? driverName;
  String? driverContact;
  bool? transportRequired;
  String? transportRoute;
  double? amount;
  bool? hostelRequired;
  double? hostelFees;
  String? religion;
  String? email;
  String? password;
  String? roles;

  StudentModel({
    this.studentId,
    this.studentCode,
    this.academicYear,
    this.admissionNumber,
    this.firstName,
    this.lastName,
    this.gender,
    this.dob,
    this.aadharNumber,
    this.classId,
    this.sectionId,
    this.className,
    this.sectionName,
    this.group,
    this.rollNo,
    this.isActive,
    this.admissionDate,
    this.mobileNumber,
    this.currentStreet,
    this.currentCity,
    this.currentState,
    this.currentPincode,
    this.currentCountry,
    this.permanentStreet,
    this.permanentCity,
    this.permanentState,
    this.permanentPincode,
    this.permanentCountry,
    this.sameAsCurrentAddress,
    this.bloodGroup,
    this.fatherName,
    this.fatherOccupation,
    this.fatherIncome,
    this.fatherContact,
    this.motherName,
    this.motherOccupation,
    this.motherIncome,
    this.motherContact,
    this.guardianContact,
    this.guardianName,
    this.guardianAddress,
    this.previousSchool,
    this.previousGrade,
    this.disabled,
    this.allergicToSomething,
    this.anyMeditationRegularly,
    this.transportId,
    this.busId,
    this.busNo,
    this.driverName,
    this.driverContact,
    this.transportRequired,
    this.transportRoute,
    this.amount,
    this.hostelRequired,
    this.hostelFees,
    this.religion,
    this.email,
    this.password,
    this.roles,
  });

  StudentModel.fromJson(Map<String, dynamic> json) {
    studentId = json['studentId'];
    studentCode = json['studentCode'];
    academicYear = json['academicYear'];
    admissionNumber = json['admissionNumber'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    gender = json['gender'];
    dob = json['dob'];
    aadharNumber = json['aadharNumber'];
    classId = json['classId'];
    sectionId = json['sectionId'];
    className = json['className'];
    sectionName = json['sectionName'];
    group = json['group'];
    rollNo = json['rollNo'];
    isActive = json['isActive'];
    admissionDate = json['admissionDate'];
    mobileNumber = json['mobileNumber'];
    currentStreet = json['currentStreet'];
    currentCity = json['currentCity'];
    currentState = json['currentState'];
    currentPincode = json['currentPincode'];
    currentCountry = json['currentCountry'];
    permanentStreet = json['permanentStreet'];
    permanentCity = json['permanentCity'];
    permanentState = json['permanentState'];
    permanentPincode = json['permanentPincode'];
    permanentCountry = json['permanentCountry'];
    sameAsCurrentAddress = json['sameAsCurrentAddress'];
    bloodGroup = json['bloodGroup'];
    fatherName = json['fatherName'];
    fatherOccupation = json['fatherOccupation'];
    fatherIncome = json['fatherIncome'];
    fatherContact = json['fatherContact'];
    motherName = json['motherName'];
    motherOccupation = json['motherOccupation'];
    motherIncome = json['motherIncome'];
    motherContact = json['motherContact'];
    guardianContact = json['guardianContact'];
    guardianName = json['guardianName'];
    guardianAddress = json['guardianAddress'];
    previousSchool = json['previousSchool'];
    previousGrade = json['previousGrade'];
    disabled = json['disabled'];
    allergicToSomething = json['allergicToSomething'];
    anyMeditationRegularly = json['anyMeditationRegularly'];
    transportId = json['transportId'];
    busId = json['busId'];
    busNo = json['busNo'];
    driverName = json['driverName'];
    driverContact = json['driverContact'];
    transportRequired = json['transportRequired'];
    transportRoute = json['transportRoute'];
    amount = json['amount'];
    hostelRequired = json['hostelRequired'];
    hostelFees = json['hostelFees'];
    religion = json['religion'];
    email = json['email'];
    password = json['password'];
    roles = json['roles'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['studentId'] = studentId;
    data['studentCode'] = studentCode;
    data['academicYear'] = academicYear;
    data['admissionNumber'] = admissionNumber;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['gender'] = gender;
    data['dob'] = dob;
    data['aadharNumber'] = aadharNumber;
    data['classId'] = classId;
    data['sectionId'] = sectionId;
    data['className'] = className;
    data['sectionName'] = sectionName;
    data['group'] = group;
    data['rollNo'] = rollNo;
    data['isActive'] = isActive;
    data['admissionDate'] = admissionDate;
    data['mobileNumber'] = mobileNumber;
    data['currentStreet'] = currentStreet;
    data['currentCity'] = currentCity;
    data['currentState'] = currentState;
    data['currentPincode'] = currentPincode;
    data['currentCountry'] = currentCountry;
    data['permanentStreet'] = permanentStreet;
    data['permanentCity'] = permanentCity;
    data['permanentState'] = permanentState;
    data['permanentPincode'] = permanentPincode;
    data['permanentCountry'] = permanentCountry;
    data['sameAsCurrentAddress'] = sameAsCurrentAddress;
    data['bloodGroup'] = bloodGroup;
    data['fatherName'] = fatherName;
    data['fatherOccupation'] = fatherOccupation;
    data['fatherIncome'] = fatherIncome;
    data['fatherContact'] = fatherContact;
    data['motherName'] = motherName;
    data['motherOccupation'] = motherOccupation;
    data['motherIncome'] = motherIncome;
    data['motherContact'] = motherContact;
    data['guardianContact'] = guardianContact;
    data['guardianName'] = guardianName;
    data['guardianAddress'] = guardianAddress;
    data['previousSchool'] = previousSchool;
    data['previousGrade'] = previousGrade;
    data['disabled'] = disabled;
    data['allergicToSomething'] = allergicToSomething;
    data['anyMeditationRegularly'] = anyMeditationRegularly;
    data['transportId'] = transportId;
    data['busId'] = busId;
    data['busNo'] = busNo;
    data['driverName'] = driverName;
    data['driverContact'] = driverContact;
    data['transportRequired'] = transportRequired;
    data['transportRoute'] = transportRoute;
    data['amount'] = amount;
    data['hostelRequired'] = hostelRequired;
    data['hostelFees'] = hostelFees;
    data['religion'] = religion;
    data['email'] = email;
    data['password'] = password;
    data['roles'] = roles;
    return data;
  }
}

class TeacherProfileData {
  int? teacherId;
  String? teacherCode;
  String? title;
  String? firstName;
  String? middleName;
  String? lastName;
  String? dob;
  String? gender;
  String? bloodGroup;
  String? maritalStatus;
  String? nationality;
  String? fatherName;
  String? motherName;
  String? contact;
  String? highestDegree;
  String? specialization;
  String? teachingExperience;
  String? skills;
  String? majorSubject;
  String? minorSubject;
  String? disabled;
  String? allergic;
  String? anyMeditationRegularly;
  int? basicSalary;
  int? allowance;
  int? classId;
  int? sectionId;
  String? className;
  String? sectionName;
  String? bankName;
  int? accountNumber;
  int? monthlyPaidLeaveQuota;
  bool? active;
  String? status;
  String? email;
  String? password;
  List<String>? roles;
  String? ifscCode;

  TeacherProfileData({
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

  TeacherProfileData.fromJson(Map<String, dynamic> json) {
    teacherId = json['teacherId'];
    teacherCode = json['teacherCode'];
    title = json['title'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    dob = json['dob'];
    gender = json['gender'];
    bloodGroup = json['bloodGroup'];
    maritalStatus = json['maritalStatus'];
    nationality = json['nationality'];
    fatherName = json['fatherName'];
    motherName = json['motherName'];
    contact = json['contact'];
    highestDegree = json['highestDegree'];
    specialization = json['specialization'];
    teachingExperience = json['teachingExperience'];
    skills = json['skills'];
    majorSubject = json['majorSubject'];
    minorSubject = json['minorSubject'];
    disabled = json['disabled'];
    allergic = json['allergic'];
    anyMeditationRegularly = json['anyMeditationRegularly'];
    basicSalary = json['basicSalary'].toInt();
    allowance = json['allowance'].toInt();
    classId = json['classId'];
    sectionId = json['sectionId'];
    className = json['className'];
    sectionName = json['sectionName'];
    bankName = json['bankName'];
    accountNumber = json['accountNumber'];
    monthlyPaidLeaveQuota = json['monthlyPaidLeaveQuota'];
    active = json['active'];
    status = json['status'];
    email = json['email'];
    password = json['password'];
    roles = json['roles'].cast<String>();
    ifscCode = json['ifscCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teacherId'] = teacherId;
    data['teacherCode'] = teacherCode;
    data['title'] = title;
    data['firstName'] = firstName;
    data['middleName'] = middleName;
    data['lastName'] = lastName;
    data['dob'] = dob;
    data['gender'] = gender;
    data['bloodGroup'] = bloodGroup;
    data['maritalStatus'] = maritalStatus;
    data['nationality'] = nationality;
    data['fatherName'] = fatherName;
    data['motherName'] = motherName;
    data['contact'] = contact;
    data['highestDegree'] = highestDegree;
    data['specialization'] = specialization;
    data['teachingExperience'] = teachingExperience;
    data['skills'] = skills;
    data['majorSubject'] = majorSubject;
    data['minorSubject'] = minorSubject;
    data['disabled'] = disabled;
    data['allergic'] = allergic;
    data['anyMeditationRegularly'] = anyMeditationRegularly;
    data['basicSalary'] = basicSalary;
    data['allowance'] = allowance;
    data['classId'] = classId;
    data['sectionId'] = sectionId;
    data['className'] = className;
    data['sectionName'] = sectionName;
    data['bankName'] = bankName;
    data['accountNumber'] = accountNumber;
    data['monthlyPaidLeaveQuota'] = monthlyPaidLeaveQuota;
    data['active'] = active;
    data['status'] = status;
    data['email'] = email;
    data['password'] = password;
    data['roles'] = roles;
    data['ifscCode'] = ifscCode;
    return data;
  }
}
