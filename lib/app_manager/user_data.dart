import 'package:get_storage/get_storage.dart';
import 'package:venture_edu_pro/core/base/navigation_service.dart';
import 'package:venture_edu_pro/data_modal/student_models.dart';

import '../core/routes/app_routes.dart';
import '../data_modal/login_modal.dart';

class UserData with NavigationService {
  final loginData = GetStorage('loginData');
  final profileData = GetStorage('profileData');
  final teacherProfileData = GetStorage('teacherProfileData');

  var setOnboardingVal = GetStorage('onboardingVal');
  final loginTime = GetStorage('loginTime');
  final baseUrl = GetStorage('baseUrl');

  LoginModal get getLoginData =>
      LoginModal.fromJson(loginData.read('loginData') ?? {});

  StudentModel get getProfileData {
    try {
      final data = profileData.read('profileData');
      if (data == null) {
        return StudentModel();
      }
      if (data is Map<String, dynamic>) {
        return StudentModel.fromJson(data);
      } else {
        print(
          'Warning: Student profile data is not a Map, returning empty profile',
        );
        return StudentModel();
      }
    } catch (e) {
      print('Error reading student profile data: $e');
      return StudentModel();
    }
  }

  TeacherProfileData get getTeacherProfileData {
    try {
      final data = teacherProfileData.read('teacherProfileData');
      if (data == null) {
        return TeacherProfileData();
      }
      if (data is Map<String, dynamic>) {
        return TeacherProfileData.fromJson(data);
      } else {
        print(
          'Warning: Teacher profile data is not a Map, returning empty profile',
        );
        return TeacherProfileData();
      }
    } catch (e) {
      print('Error reading teacher profile data: $e');
      return TeacherProfileData();
    }
  }

  String? get getLoginTime => loginTime.read('loginTime');
  String? get getBaseUrl => baseUrl.read('baseUrl');

  void addLoginData(dynamic val) async {
    await loginData.write('loginData', val);
  }

  void addProfileData(StudentModel val) async {
    try {
      // Convert StudentModel to Map before storing
      final Map<String, dynamic> dataToStore = {
        'studentId': val.studentId,
        'studentCode': val.studentCode,
        'academicYear': val.academicYear,
        'admissionNumber': val.admissionNumber,
        'firstName': val.firstName,
        'lastName': val.lastName,
        'gender': val.gender,
        'dob': val.dob,
        'aadharNumber': val.aadharNumber,
        'classId': val.classId,
        'sectionId': val.sectionId,
        'className': val.className,
        'sectionName': val.sectionName,
        'group': val.group,
        'rollNo': val.rollNo,
        'isActive': val.isActive,
        'admissionDate': val.admissionDate,
        'mobileNumber': val.mobileNumber,
        'currentStreet': val.currentStreet,
        'currentCity': val.currentCity,
        'currentState': val.currentState,
        'currentPincode': val.currentPincode,
        'currentCountry': val.currentCountry,
        'permanentStreet': val.permanentStreet,
        'permanentCity': val.permanentCity,
        'permanentState': val.permanentState,
        'permanentPincode': val.permanentPincode,
        'permanentCountry': val.permanentCountry,
        'sameAsCurrentAddress': val.sameAsCurrentAddress,
        'bloodGroup': val.bloodGroup,
        'fatherName': val.fatherName,
        'fatherOccupation': val.fatherOccupation,
        'fatherIncome': val.fatherIncome,
        'fatherContact': val.fatherContact,
        'motherName': val.motherName,
        'motherOccupation': val.motherOccupation,
        'motherIncome': val.motherIncome,
        'motherContact': val.motherContact,
        'guardianContact': val.guardianContact,
        'guardianName': val.guardianName,
        'guardianAddress': val.guardianAddress,
        'previousSchool': val.previousSchool,
        'previousGrade': val.previousGrade,
        'disabled': val.disabled,
        'allergicToSomething': val.allergicToSomething,
        'anyMeditationRegularly': val.anyMeditationRegularly,
        'transportId': val.transportId,
        'busId': val.busId,
        'busNo': val.busNo,
        'driverName': val.driverName,
        'driverContact': val.driverContact,
        'transportRequired': val.transportRequired,
        'transportRoute': val.transportRoute,
        'amount': val.amount,
        'hostelRequired': val.hostelRequired,
        'hostelFees': val.hostelFees,
        'religion': val.religion,
        'email': val.email,
        'password': val.password,
        'roles': val.roles,
      };
      await profileData.write('profileData', dataToStore);
      print('Student profile data stored successfully');
    } catch (e) {
      print('Error storing student profile data: $e');
    }
  }

  void addTeacherProfileData(TeacherProfileData val) async {
    try {
      // Convert TeacherProfileData to Map before storing
      final Map<String, dynamic> dataToStore = {
        'teacherId': val.teacherId,
        'teacherCode': val.teacherCode,
        'title': val.title,
        'firstName': val.firstName,
        'middleName': val.middleName,
        'lastName': val.lastName,
        'dob': val.dob,
        'gender': val.gender,
        'bloodGroup': val.bloodGroup,
        'maritalStatus': val.maritalStatus,
        'nationality': val.nationality,
        'fatherName': val.fatherName,
        'motherName': val.motherName,
        'contact': val.contact,
        'highestDegree': val.highestDegree,
        'specialization': val.specialization,
        'teachingExperience': val.teachingExperience,
        'skills': val.skills,
        'majorSubject': val.majorSubject,
        'minorSubject': val.minorSubject,
        'disabled': val.disabled,
        'allergic': val.allergic,
        'anyMeditationRegularly': val.anyMeditationRegularly,
        'basicSalary': val.basicSalary,
        'allowance': val.allowance,
        'classId': val.classId,
        'sectionId': val.sectionId,
        'className': val.className,
        'sectionName': val.sectionName,
        'bankName': val.bankName,
        'accountNumber': val.accountNumber,
        'monthlyPaidLeaveQuota': val.monthlyPaidLeaveQuota,
        'active': val.active,
        'status': val.status,
        'email': val.email,
        'password': val.password,
        'roles': val.roles,
        'ifscCode': val.ifscCode,
      };
      await teacherProfileData.write('teacherProfileData', dataToStore);
      print('Teacher profile data stored successfully');
    } catch (e) {
      print('Error storing teacher profile data: $e');
    }
  }

  void setLoginTime(dynamic val) async {
    await loginTime.write('loginTime', val);
  }

  void setBaseUrl(dynamic val) async {
    await baseUrl.write('baseUrl', val);
  }

  setOnboardingScreen(dynamic val) async {
    await setOnboardingVal.write('onboardingVal', val);
  }

  int? get getOnboardingVal => setOnboardingVal.read('onboardingVal') ?? 0;

  void removeUserData() async {
    await loginData.remove('loginData');
    await profileData.remove('profileData');
    await teacherProfileData.remove('teacherProfileData');
    await loginTime.remove('loginTime');
    await baseUrl.remove('baseUrl');
    pushAndRemoveUntil(AppRoutes.login);
  }
}
