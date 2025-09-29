import 'package:get/get.dart';
import '../../../core/base/baseController.dart';
import '../../../apihelper/repositories/apirepository.dart';
import '../../../apihelper/api_provider/end_points.dart';
import '../../../data_modal/teacher_models.dart';
import '../../../data_modal/student_registration_models.dart';

class AdminCTApprovalController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<TeacherModel> teachers = <TeacherModel>[].obs;
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<SectionModel> sections = <SectionModel>[].obs;
  
  // For assignment state
  final RxMap<int, bool> isAssigning = <int, bool>{}.obs;
  final RxMap<int, ClassModel?> selectedClass = <int, ClassModel?>{}.obs;
  final RxMap<int, SectionModel?> selectedSection = <int, SectionModel?>{}.obs;
  
  // Force refresh trigger
  final RxInt refreshTrigger = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadTeachers();
    loadClasses();
  }

  Future<void> loadTeachers() async {
    setLoadingState(true);
    try {
      print('Loading teachers...');
      final response = await _api.getApi(EndPoints.getAllTeachers);
      print('Teachers API response: ${response.body}');
      final List data = response.body?['data'] ?? [];
      teachers.assignAll(data.map((e) => TeacherModel.fromJson(e)).toList());
      print('Loaded ${teachers.length} teachers');
    } catch (e) {
      print('Error loading teachers: $e');
      showErrorMessage(message: 'Failed to load teachers: ${e.toString()}');
    } finally {
      setLoadingState(false);
      print('Loading state set to false');
    }
  }

  Future<void> refreshData() async {
    await Future.wait([
      loadTeachers(),
      loadClasses(),
    ]);
  }

  Future<void> loadClasses() async {
    try {
      final response = await _api.getApi(EndPoints.getAllClasses);
      final List data = response.body?['data'] ?? [];
      final classList = data.map((e) => ClassModel.fromJson(e)).toList();
      
      // Remove duplicates based on classId
      final uniqueClasses = <int, ClassModel>{};
      for (final cls in classList) {
        uniqueClasses[cls.classId] = cls;
      }
      
      classes.assignAll(uniqueClasses.values.toList());
    } catch (e) {
      print('Error loading classes: $e');
    }
  }

  Future<void> loadSections(int classId) async {
    try {
      final response = await _api.getApi(
        EndPoints.getSectionsByClassId,
        query: {'classId': classId.toString()},
      );
      final List data = response.body?['data'] ?? [];
      final sectionList = data.map((e) => SectionModel.fromJson(e)).toList();
      
      // Remove duplicates based on sectionId
      final uniqueSections = <int, SectionModel>{};
      for (final section in sectionList) {
        uniqueSections[section.sectionId] = section;
      }
      
      sections.assignAll(uniqueSections.values.toList());
      
      // Clear selected sections for all teachers since sections list has changed
      selectedSection.clear();
      
      // Also clear any invalid class selections
      selectedClass.removeWhere((teacherId, classModel) {
        if (classModel == null) return true;
        return !classes.any((c) => c.classId == classModel.classId);
      });
      
      update(); // Trigger UI update after loading sections
    } catch (e) {
      print('Error loading sections: $e');
      showErrorMessage(message: 'Failed to load sections');
    }
  }

  void onClassSelected(int teacherId, ClassModel? classModel) {
    print('Class selected for teacher $teacherId: ${classModel?.className}');
    selectedClass[teacherId] = classModel;
    selectedSection[teacherId] = null;
    if (classModel != null) {
      print('Loading sections for classId: ${classModel.classId}');
      loadSections(classModel.classId);
    }
    refreshTrigger.value++; // Force immediate UI update
    update(); // Trigger UI update
  }

  void onSectionSelected(int teacherId, SectionModel? sectionModel) {
    print('Section selected for teacher $teacherId: ${sectionModel?.sectionName}');
    selectedSection[teacherId] = sectionModel;
    refreshTrigger.value++; // Force immediate UI update
    update(); // Trigger UI update
  }

  // Helper method to get valid selected class for a teacher
  ClassModel? getValidSelectedClass(int teacherId) {
    final selected = selectedClass[teacherId];
    if (selected == null || classes.isEmpty) return null;
    
    // Check if the selected class still exists in the current classes list
    final exists = classes.any((c) => c.classId == selected.classId);
    if (!exists) {
      // Clear the invalid selection
      selectedClass[teacherId] = null;
      return null;
    }
    
    return selected;
  }

  // Helper method to get valid selected section for a teacher
  SectionModel? getValidSelectedSection(int teacherId) {
    final selected = selectedSection[teacherId];
    if (selected == null || sections.isEmpty) return null;
    
    // Check if the selected section still exists in the current sections list
    final exists = sections.any((s) => s.sectionId == selected.sectionId);
    if (!exists) {
      // Clear the invalid selection
      selectedSection[teacherId] = null;
      return null;
    }
    
    return selected;
  }

  Future<void> makeClassTeacher(int teacherId) async {
    try {
      setLoadingState(true);
      print('Making teacher $teacherId a class teacher');
      await _api.putApiCall(
        '${EndPoints.updateTeacherRole}/$teacherId',
        ['CLASSTEACHER'],
      );
      isAssigning[teacherId] = true;
      print('Teacher $teacherId is now in assignment mode');
      await loadTeachers();
      // Small delay to ensure data is loaded
      await Future.delayed(const Duration(milliseconds: 100));
      refreshTrigger.value++; // Force immediate UI update
      update(); // Force UI update
      Get.snackbar('Success', 'Teacher role updated to Class Teacher');
    } catch (e) {
      print('Error making class teacher: $e');
      Get.snackbar('Error', 'Failed to update teacher role');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> makeTeacher(int teacherId) async {
    try {
      setLoadingState(true);
      print('Making teacher $teacherId a regular teacher');
      await _api.putApiCall(
        '${EndPoints.updateTeacherRole}/$teacherId',
        ['TEACHER'],
      );
      isAssigning[teacherId] = false;
      selectedClass[teacherId] = null;
      selectedSection[teacherId] = null;
      await loadTeachers();
      // Small delay to ensure data is loaded
      await Future.delayed(const Duration(milliseconds: 100));
      refreshTrigger.value++; // Force immediate UI update
      update(); // Force UI update
      Get.snackbar('Success', 'Teacher role updated to Teacher');
    } catch (e) {
      print('Error making teacher: $e');
      Get.snackbar('Error', 'Failed to update teacher role');
    } finally {
      setLoadingState(false);
    }
  }

  Future<void> assignClassSection(int teacherId) async {
    final teacher = teachers.firstWhere((t) => t.teacherId == teacherId);
    final classModel = selectedClass[teacherId];
    final sectionModel = selectedSection[teacherId];

    if (classModel == null || sectionModel == null) {
      Get.snackbar('Error', 'Please select both class and section');
      return;
    }

    try {
      setLoadingState(true);
      
      // Update teacher with class and section assignment
      final updatedTeacher = TeacherModel(
        teacherId: teacher.teacherId,
        teacherCode: teacher.teacherCode,
        title: teacher.title,
        firstName: teacher.firstName,
        middleName: teacher.middleName,
        lastName: teacher.lastName,
        dob: teacher.dob,
        gender: teacher.gender,
        bloodGroup: teacher.bloodGroup,
        maritalStatus: teacher.maritalStatus,
        nationality: teacher.nationality,
        fatherName: teacher.fatherName,
        motherName: teacher.motherName,
        contact: teacher.contact,
        highestDegree: teacher.highestDegree,
        specialization: teacher.specialization,
        teachingExperience: teacher.teachingExperience,
        skills: teacher.skills,
        majorSubject: teacher.majorSubject,
        minorSubject: teacher.minorSubject,
        disabled: teacher.disabled,
        allergic: teacher.allergic,
        anyMeditationRegularly: teacher.anyMeditationRegularly,
        basicSalary: teacher.basicSalary,
        allowance: teacher.allowance,
        classId: classModel.classId,
        sectionId: sectionModel.sectionId,
        className: teacher.className,
        sectionName: teacher.sectionName,
        bankName: teacher.bankName,
        accountNumber: teacher.accountNumber,
        monthlyPaidLeaveQuota: teacher.monthlyPaidLeaveQuota,
        active: teacher.active,
        status: teacher.status,
        email: teacher.email,
        password: teacher.password,
        roles: ['CLASSTEACHER'],
        ifscCode: teacher.ifscCode,
      );

      await _api.putApiCall(
        EndPoints.updateTeacher,
        updatedTeacher.toJson(),
      );

      isAssigning[teacherId] = false;
      selectedClass[teacherId] = null;
      selectedSection[teacherId] = null;
      await loadTeachers();
      // Small delay to ensure data is loaded
      await Future.delayed(const Duration(milliseconds: 100));
      refreshTrigger.value++; // Force immediate UI update
      update(); // Force UI update
      Get.snackbar('Success', 'Class Teacher assigned successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to assign class teacher');
    } finally {
      setLoadingState(false);
    }
  }

  void revertAssignment(int teacherId) {
    print('Reverting assignment for teacher $teacherId');
    isAssigning[teacherId] = false;
    selectedClass[teacherId] = null;
    selectedSection[teacherId] = null;
    refreshTrigger.value++; // Force immediate UI update
    update(); // Force immediate UI update
    Get.snackbar('Info', 'Assignment reverted');
  }

  bool isClassTeacher(TeacherModel teacher) {
    return teacher.roles?.contains('CLASSTEACHER') ?? false;
  }

  bool isAssigningTeacher(int teacherId) {
    return isAssigning[teacherId] ?? false;
  }

  // Force refresh the entire UI
  void forceRefresh() {
    refreshTrigger.value++;
    update();
  }
}
