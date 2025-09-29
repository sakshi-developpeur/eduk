import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/student_record_models.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_profile/services/teacher_service.dart';
import '../services/students_list_service.dart';

class StudentsListController extends BaseController {
  final StudentsListService _service = Get.find<StudentsListService>();
  final TeacherService _teacherProfileService = TeacherService();
  final RxList<StudentRecordModel> students = <StudentRecordModel>[].obs;
  final RxInt classId = 5.obs;
  final RxInt sectionId = 5.obs;
  final RxString searchQuery = ''.obs;
  final RxString genderFilter = 'all'.obs; // all | male | female

  @override
  void onInit() {
    super.onInit();
    () async {
      await _loadTeacher();
      await loadStudents();
    }();
  }

  Future<void> _loadTeacher() async {
    try {
      setLoadingState(true);
      // sample: get teacher id from login data or default to 3
      final teacherId = UserData().getLoginData.teacherId ?? 3;
      final data = await _teacherProfileService.getTeacherById(teacherId);
      if (data != null) classId.value = data.classId ?? 0;
      if (data != null) sectionId.value = data.sectionId ?? 0;
    } catch (e) {
      print('Error loading teacher profile: $e');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> loadStudents() async {
    try {
      setLoadingState(true);
      final list = await _service.getStudentsByClassAndSection(
        classId: classId.value.toString(),
        sectionId: sectionId.value.toString(),
      );
      students.assignAll(list);
    } catch (e) {
      print('Error loading students list: $e');
    } finally {
      setLoadingState(false);
    }
  }

  List<StudentRecordModel> get filteredStudents {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return students;
    return students.where((s) {
      final name = '${s.firstName} ${s.lastName}'.toLowerCase();
      final roll = s.rollNo.toString();
      final matchesQuery = name.contains(q) || roll.contains(q);
      final g = s.gender.toLowerCase();
      final matchesGender = genderFilter.value == 'all'
          ? true
          : genderFilter.value == 'male'
          ? g.startsWith('m')
          : g.startsWith('f');
      return matchesQuery && matchesGender;
    }).toList();
  }

  Future<void> refreshList() async {
    await loadStudents();
  }
}
