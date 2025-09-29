import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/student_student_modals.dart';
import '../services/assignment_service.dart';

class SubjectOption {
  final int id;
  final String name;
  const SubjectOption({required this.id, required this.name});
}

class AssignmentController extends BaseController {
  final AssignmentService _service = Get.find<AssignmentService>();

  // Dropdown data
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<SubjectOption> subjects = <SubjectOption>[].obs;

  // Selected values
  final Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  final Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  final Rx<SubjectOption?> selectedSubject = Rx<SubjectOption?>(null);

  // Form controllers
  final TextEditingController homeworkTitleCtrl = TextEditingController();
  final TextEditingController homeworkDescCtrl = TextEditingController();
  final TextEditingController classworkTitleCtrl = TextEditingController();
  final TextEditingController classworkDescCtrl = TextEditingController();
  final TextEditingController instructionsCtrl = TextEditingController();
  final TextEditingController resourcesCtrl = TextEditingController();
  final RxString homeworkDate = ''.obs;

  // Teacher homework list
  final RxList<HomeworkModel> teacherHomework = <HomeworkModel>[].obs;

  int get _teacherId => UserData().getLoginData.teacherId ?? 0;

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      setLoadingState(true);
      await loadClasses();
      await loadTeacherHomework();
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> loadClasses() async {
    final list = await _service.getAllClasses();
    classes.assignAll(list);
  }

  Future<void> onSelectClass(ClassModel? c) async {
    selectedClass.value = c;
    selectedSection.value = null;
    selectedSubject.value = null;
    sections.clear();
    subjects.clear();
    if (c == null) return;
    await _loadSections(c.classId);
    await _loadSubjects(c.classId);
  }

  Future<void> _loadSections(int classId) async {
    final list = await _service.getSectionsByClassId(classId);
    sections.assignAll(list);
  }

  Future<void> _loadSubjects(int classId) async {
    final list = await _service.getSubjectsByClassId(classId);
    subjects.assignAll(list);
  }

  Future<void> onSelectSection(SectionModel? s) async {
    selectedSection.value = s;
  }

  Future<void> onSelectSubject(SubjectOption? s) async {
    selectedSubject.value = s;
  }

  Future<void> pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      final yyyy = picked.year.toString().padLeft(4, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      final dd = picked.day.toString().padLeft(2, '0');
      homeworkDate.value = '$yyyy-$mm-$dd';
    }
  }

  bool get _isFormValid {
    return selectedClass.value != null &&
        selectedSection.value != null &&
        selectedSubject.value != null &&
        (homeworkTitleCtrl.text.isNotEmpty ||
            classworkTitleCtrl.text.isNotEmpty) &&
        homeworkDate.value.isNotEmpty;
  }

  Future<void> submitHomework() async {
    if (!_isFormValid) {
      showErrorMessage(message: 'Please fill required fields');
      return;
    }

    try {
      setLoadingState(true);
      final c = selectedClass.value!;
      final s = selectedSection.value!;
      final sub = selectedSubject.value!;

      final body = {
        'classId': c.classId,
        'className': c.className,
        'sectionId': s.sectionId,
        'sectionName': s.sectionName,
        'streamId': 0,
        'streamName': '',
        'subjectId': sub.id,
        'subjectName': sub.name,
        'teacherId': _teacherId,
        'homeworkDate': homeworkDate.value,
        'homeworkId': 0,
        'homeworkTitle': homeworkTitleCtrl.text,
        'homeworkDescription': homeworkDescCtrl.text,
        'classworkTitle': classworkTitleCtrl.text,
        'classworkDescription': classworkDescCtrl.text,
        'instructions': instructionsCtrl.text,
        'resources': resourcesCtrl.text,
      };

      final ok = await _service.createHomework(body);
      if (ok) {
        showSuccessMessage(message: 'Homework assigned');
        await loadTeacherHomework();
      } else {
        showErrorMessage(message: 'Failed to assign homework');
      }
    } catch (e) {
      showErrorMessage(message: 'Error: $e');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> loadTeacherHomework() async {
    final list = await _service.getHomeworkByTeacher(_teacherId);
    teacherHomework.assignAll(list);
  }

  @override
  void onClose() {
    homeworkTitleCtrl.dispose();
    homeworkDescCtrl.dispose();
    classworkTitleCtrl.dispose();
    classworkDescCtrl.dispose();
    instructionsCtrl.dispose();
    resourcesCtrl.dispose();
    super.onClose();
  }
}
