import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';

class SectionManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<SectionModel> sections = <SectionModel>[].obs;
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isFilterVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSections();
    loadClasses();
  }

  /// Load all sections
  Future<void> loadSections() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllSections);
      final List data = response.body?['data'] ?? [];
      sections.assignAll(data.map((e) => SectionModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load sections: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load all classes for dropdown
  Future<void> loadClasses() async {
    try {
      final response = await _api.getApi(EndPoints.getAllClasses);
      final List data = response.body?['data'] ?? [];
      classes.assignAll(data.map((e) => ClassModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load classes: $e');
    }
  }

  /// Refresh sections list
  Future<void> refreshSections() async {
    await loadSections();
  }

  /// Get filtered sections based on search query
  List<SectionModel> get filteredSections {
    if (searchQuery.value.isEmpty) {
      return sections;
    }
    return sections.where((section) {
      return section.sectionName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             section.className.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new section
  Future<void> addSection(int classId, String sectionName) async {
    try {
      setLoadingState(true);
      final selectedClass = classes.firstWhere((c) => c.classId == classId);
      final response = await _api.postApi(
        EndPoints.createSection,
        {
          'sectionId': 0,
          'sectionName': sectionName,
          'isActive': true,
          'classId': classId,
          'className': selectedClass.className,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Section added successfully');
        await loadSections();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add section: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing section
  Future<void> updateSection(SectionModel sectionModel, int classId, String sectionName) async {
    try {
      setLoadingState(true);
      final selectedClass = classes.firstWhere((c) => c.classId == classId);
      final response = await _api.putApiCall(
        EndPoints.updateSection,
        {
          'sectionId': sectionModel.sectionId,
          'sectionName': sectionName,
          'isActive': sectionModel.isActive,
          'classId': classId,
          'className': selectedClass.className,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Section updated successfully');
        await loadSections();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update section: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete section
  Future<void> deleteSection(SectionModel sectionModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteSection,
        query: {'sectionId': sectionModel.sectionId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Section deleted successfully');
        await loadSections();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete section: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Toggle filter visibility
  void toggleFilter() {
    isFilterVisible.value = !isFilterVisible.value;
  }

  /// Clear search query
  void clearSearch() {
    searchQuery.value = '';
  }
}

