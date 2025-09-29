import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';

class ClassManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isFilterVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadClasses();
  }

  /// Load all classes
  Future<void> loadClasses() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllClasses);
      final List data = response.body?['data'] ?? [];
      classes.assignAll(data.map((e) => ClassModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load classes: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh classes list
  Future<void> refreshClasses() async {
    await loadClasses();
  }

  /// Get filtered classes based on search query
  List<ClassModel> get filteredClasses {
    if (searchQuery.value.isEmpty) {
      return classes;
    }
    return classes.where((cls) {
      return cls.className.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new class
  Future<void> addClass(String className) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.createClass,
        {
          'classId': 0,
          'className': className,
          'isActive': true,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class added successfully');
        await loadClasses();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add class: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing class
  Future<void> updateClass(ClassModel classModel, String newClassName) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateClass,
        {
          'classId': classModel.classId,
          'className': newClassName,
          'isActive': classModel.isActive,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class updated successfully');
        await loadClasses();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update class: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete class
  Future<void> deleteClass(ClassModel classModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteClass,
        query: {'classId': classModel.classId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class deleted successfully');
        await loadClasses();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete class: $e');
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
