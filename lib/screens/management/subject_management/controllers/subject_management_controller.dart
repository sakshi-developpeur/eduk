import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/subject_model.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';

class SubjectManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<SubjectModel> subjects = <SubjectModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isFilterVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSubjects();
  }

  /// Load all subjects
  Future<void> loadSubjects() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllSubjects);
      final List data = response.body?['data'] ?? [];
      subjects.assignAll(data.map((e) => SubjectModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load subjects: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh subjects list
  Future<void> refreshSubjects() async {
    await loadSubjects();
  }

  /// Get filtered subjects based on search query
  List<SubjectModel> get filteredSubjects {
    if (searchQuery.value.isEmpty) {
      return subjects;
    }
    return subjects.where((subject) {
      return subject.subjectName.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new subject
  Future<void> addSubject(String subjectName) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.createSubject,
        {
          'subjectId': 0,
          'subjectName': subjectName,
          'isActive': true,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Subject added successfully');
        await loadSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add subject: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing subject
  Future<void> updateSubject(SubjectModel subjectModel, String subjectName) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateSubject,
        {
          'subjectId': subjectModel.subjectId,
          'subjectName': subjectName,
          'isActive': subjectModel.isActive,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Subject updated successfully');
        await loadSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update subject: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete subject
  Future<void> deleteSubject(SubjectModel subjectModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteSubject,
        query: {'subjectId': subjectModel.subjectId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Subject deleted successfully');
        await loadSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete subject: $e');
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

