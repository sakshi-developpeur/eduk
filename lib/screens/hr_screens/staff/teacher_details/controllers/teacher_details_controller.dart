import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';

class TeacherDetailsController extends BaseController {
  final Rx<TeacherModel?> teacher = Rx<TeacherModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _loadTeacherData();
  }

  void _loadTeacherData() {
    try {
      // Get teacher data from arguments
      final teacherData = Get.arguments as TeacherModel?;
      if (teacherData != null) {
        teacher.value = teacherData;
      } else {
        showErrorMessage(message: 'Teacher data not found');
        Get.back();
      }
    } catch (e) {
      print('Error loading teacher data: $e');
      showErrorMessage(message: 'Failed to load teacher details');
      Get.back();
    }
  }

  void refreshTeacherData() {
    _loadTeacherData();
  }

  String getFullName() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final title = teacherData.title ?? '';
    final firstName = teacherData.firstName ?? '';
    final middleName = teacherData.middleName ?? '';
    final lastName = teacherData.lastName ?? '';

    String fullName = title.isNotEmpty ? '$title ' : '';
    fullName += firstName;
    if (middleName.isNotEmpty) {
      fullName += ' $middleName';
    }
    if (lastName.isNotEmpty) {
      fullName += ' $lastName';
    }

    return fullName.trim();
  }

  String getContactInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final contact = teacherData.contact ?? '';
    final email = teacherData.email ?? '';

    if (contact.isNotEmpty && email.isNotEmpty) {
      return '$contact • $email';
    } else if (contact.isNotEmpty) {
      return contact;
    } else if (email.isNotEmpty) {
      return email;
    }

    return 'No contact information';
  }

  String getClassSection() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final className = teacherData.className ?? '';
    final sectionName = teacherData.sectionName ?? '';

    if (className.isNotEmpty && sectionName.isNotEmpty) {
      return '$className - $sectionName';
    } else if (className.isNotEmpty) {
      return className;
    } else if (sectionName.isNotEmpty) {
      return sectionName;
    }

    return 'Not assigned';
  }

  String getSalaryInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final basicSalary = teacherData.basicSalary ?? 0.0;
    final allowance = teacherData.allowance ?? 0.0;
    final total = basicSalary + allowance;

    return '₹${total.toStringAsFixed(0)} (Basic: ₹${basicSalary.toStringAsFixed(0)} + Allowance: ₹${allowance.toStringAsFixed(0)})';
  }

  String getExperienceInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final experience = teacherData.teachingExperience ?? '';
    return experience.isNotEmpty ? experience : 'Not specified';
  }

  String getSpecializationInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final degree = teacherData.highestDegree ?? '';
    final specialization = teacherData.specialization ?? '';

    if (degree.isNotEmpty && specialization.isNotEmpty) {
      return '$degree in $specialization';
    } else if (degree.isNotEmpty) {
      return degree;
    } else if (specialization.isNotEmpty) {
      return specialization;
    }

    return 'Not specified';
  }

  String getSubjectsInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final majorSubject = teacherData.majorSubject ?? '';
    final minorSubject = teacherData.minorSubject ?? '';

    if (majorSubject.isNotEmpty && minorSubject.isNotEmpty) {
      return 'Major: $majorSubject, Minor: $minorSubject';
    } else if (majorSubject.isNotEmpty) {
      return 'Major: $majorSubject';
    } else if (minorSubject.isNotEmpty) {
      return 'Minor: $minorSubject';
    }

    return 'Not specified';
  }

  String getHealthInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final disabled = teacherData.disabled ?? '';
    final allergic = teacherData.allergic ?? '';
    final meditation = teacherData.anyMeditationRegularly ?? '';

    List<String> healthInfo = [];

    if (disabled.isNotEmpty) {
      healthInfo.add('Disabled: $disabled');
    }
    if (allergic.isNotEmpty && allergic.toLowerCase() != 'none') {
      healthInfo.add('Allergic: $allergic');
    }
    if (meditation.isNotEmpty) {
      healthInfo.add('Meditation: $meditation');
    }

    return healthInfo.isNotEmpty
        ? healthInfo.join('\n')
        : 'No health information';
  }

  String getBankInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final bankName = teacherData.bankName ?? '';
    final accountNumber = teacherData.accountNumber ?? 0;
    final ifscCode = teacherData.ifscCode ?? '';

    if (bankName.isNotEmpty && accountNumber > 0) {
      return '$bankName\nAccount: $accountNumber\nIFSC: $ifscCode';
    } else if (bankName.isNotEmpty) {
      return bankName;
    }

    return 'No bank information';
  }

  String getPersonalInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final dob = teacherData.dob ?? '';
    final gender = teacherData.gender ?? '';
    final bloodGroup = teacherData.bloodGroup ?? '';
    final maritalStatus = teacherData.maritalStatus ?? '';
    final nationality = teacherData.nationality ?? '';

    List<String> personalInfo = [];

    if (dob.isNotEmpty) {
      personalInfo.add('DOB: $dob');
    }
    if (gender.isNotEmpty) {
      personalInfo.add('Gender: $gender');
    }
    if (bloodGroup.isNotEmpty) {
      personalInfo.add('Blood Group: $bloodGroup');
    }
    if (maritalStatus.isNotEmpty) {
      personalInfo.add('Marital Status: $maritalStatus');
    }
    if (nationality.isNotEmpty) {
      personalInfo.add('Nationality: $nationality');
    }

    return personalInfo.isNotEmpty
        ? personalInfo.join('\n')
        : 'No personal information';
  }

  String getFamilyInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final fatherName = teacherData.fatherName ?? '';
    final motherName = teacherData.motherName ?? '';

    List<String> familyInfo = [];

    if (fatherName.isNotEmpty) {
      familyInfo.add('Father: $fatherName');
    }
    if (motherName.isNotEmpty) {
      familyInfo.add('Mother: $motherName');
    }

    return familyInfo.isNotEmpty
        ? familyInfo.join('\n')
        : 'No family information';
  }

  String getSkillsInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final skills = teacherData.skills ?? '';
    return skills.isNotEmpty ? skills : 'No skills specified';
  }

  String getStatusInfo() {
    final teacherData = teacher.value;
    if (teacherData == null) return '';

    final active = teacherData.active ?? false;
    final status = teacherData.status ?? '';
    final roles = teacherData.roles ?? [];

    List<String> statusInfo = [];

    statusInfo.add('Active: ${active ? 'Yes' : 'No'}');
    if (status.isNotEmpty) {
      statusInfo.add('Status: $status');
    }
    if (roles.isNotEmpty) {
      statusInfo.add('Roles: ${roles.join(', ')}');
    }

    return statusInfo.join('\n');
  }
}
