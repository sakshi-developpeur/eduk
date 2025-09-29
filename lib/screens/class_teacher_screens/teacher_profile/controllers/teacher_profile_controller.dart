import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../services/teacher_service.dart';
import '../../../../app_manager/user_data.dart';

class TeacherProfileController extends BaseController {
  final TeacherService _teacherService = Get.find<TeacherService>();

  var teacher = Rxn<TeacherModel>();

  @override
  void onInit() {
    super.onInit();
    _loadTeacher();
  }

  Future<void> _loadTeacher() async {
    try {
      setLoadingState(true);
      // sample: get teacher id from login data or default to 3
      final teacherId = UserData().getLoginData.teacherId ?? 3;
      final data = await _teacherService.getTeacherById(teacherId);
      if (data != null) teacher.value = data;
    } catch (e) {
      print('Error loading teacher profile: $e');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> refreshProfile() async {
    await _loadTeacher();
  }

  String getFullName() {
    final t = teacher.value;
    if (t == null) return 'Teacher';
    return '${t.title ?? ''} ${t.firstName ?? ''} ${t.lastName ?? ''}'.trim();
  }

  String getClassSection() {
    final t = teacher.value;
    if (t == null) return 'Class - Section';
    return '${t.className ?? '-'} - ${t.sectionName ?? '-'}';
  }

  String getContact() => teacher.value?.contact ?? 'Not available';
  String getEmail() => teacher.value?.email ?? 'Not available';
  String getDob() => teacher.value?.dob ?? 'Not available';
}
