import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/user_data.dart';
import '../services/profile_service.dart';
import '../../../../data_modal/student_models.dart';

class ProfileController extends BaseController {
  final ProfileService _profileService = Get.find<ProfileService>();

  // Observable variables
  var studentProfile = Rxn<StudentModel>();

  @override
  void onInit() {
    super.onInit();
    _loadStudentProfile();
  }

  /// Load student profile data
  Future<void> _loadStudentProfile() async {
    try {
      setLoadingState(true);

      // Get student ID from local storage
      final studentId = UserData().getLoginData.studentId;
      if (studentId == null) {
        return;
      }

      // Fetch student profile
      final profile = await _profileService.getStudentProfile(studentId);
      if (profile != null) {
        studentProfile.value = profile;
        print('Student profile loaded successfully');
      } else {
        print('Failed to load student profile');
      }
    } catch (e) {
      print('Error loading student profile: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh profile data
  Future<void> refreshProfile() async {
    await _loadStudentProfile();
  }

  /// Get formatted date of birth
  String getFormattedDOB() {
    if (studentProfile.value?.dob == null) return 'Not available';
    try {
      final date = DateTime.parse(studentProfile.value!.dob!);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return studentProfile.value!.dob ?? 'Not available';
    }
  }

  /// Get formatted admission date
  String getFormattedAdmissionDate() {
    if (studentProfile.value?.admissionDate == null) return 'Not available';
    try {
      final date = DateTime.parse(studentProfile.value!.admissionDate!);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return studentProfile.value!.admissionDate ?? 'Not available';
    }
  }

  /// Get full name
  String getFullName() {
    final profile = studentProfile.value;
    if (profile == null) return 'Student';
    return '${profile.firstName ?? ''} ${profile.lastName ?? ''}'.trim();
  }

  /// Get class and section info
  String getClassSectionInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Class - Section';
    return '${profile.className ?? 'Class'} - ${profile.sectionName ?? 'Section'}';
  }

  /// Get roll number
  String getRollNumber() {
    return studentProfile.value?.rollNo?.toString() ?? 'N/A';
  }

  /// Get student code
  String getStudentCode() {
    return studentProfile.value?.studentCode ?? 'N/A';
  }

  /// Get academic year
  String getAcademicYear() {
    return studentProfile.value?.academicYear ?? 'N/A';
  }

  /// Get contact info
  String getContactInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';
    return profile.mobileNumber ?? 'Not available';
  }

  /// Get email
  String getEmail() {
    return studentProfile.value?.email ?? 'Not available';
  }

  /// Get address
  String getAddress() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';

    final street = profile.currentStreet ?? '';
    final city = profile.currentCity ?? '';
    final state = profile.currentState ?? '';
    final pincode = profile.currentPincode ?? '';

    return '$street, $city, $state $pincode'
        .replaceAll(RegExp(r',\s*,'), ', ')
        .trim();
  }

  /// Get blood group
  String getBloodGroup() {
    return studentProfile.value?.bloodGroup ?? 'Not available';
  }

  /// Get father's info
  String getFatherInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';
    return '${profile.fatherName ?? ''} (${profile.fatherOccupation ?? ''})'
        .trim();
  }

  /// Get mother's info
  String getMotherInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';
    return '${profile.motherName ?? ''} (${profile.motherOccupation ?? ''})'
        .trim();
  }

  /// Get guardian info
  String getGuardianInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';
    return '${profile.guardianName ?? ''} - ${profile.guardianContact ?? ''}'
        .trim();
  }

  /// Get transport info
  String getTransportInfo() {
    final profile = studentProfile.value;
    if (profile == null) return 'Not available';

    if (profile.transportRequired == true) {
      return 'Bus: ${profile.busNo ?? 'N/A'} (${profile.driverName ?? 'N/A'})';
    } else {
      return 'Not required';
    }
  }
}
