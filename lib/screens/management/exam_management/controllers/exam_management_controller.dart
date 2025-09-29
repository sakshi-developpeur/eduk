import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/data_modal/exam_model.dart';

class ExamManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable lists
  RxList<ExamModel> exams = <ExamModel>[].obs;

  // Search functionality
  RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadExams();
  }

  /// Load all exams
  Future<void> loadExams() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllExams);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        exams.assignAll(data.map((e) => ExamModel.fromJson(e)).toList());
      } else {
        showErrorMessage(message: 'Failed to load exams: Status ${response.statusCode}');
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load exams: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh exams list
  Future<void> refreshExams() async {
    await loadExams();
  }

  /// Get filtered exams based on search query
  List<ExamModel> get filteredExams {
    if (searchQuery.value.isEmpty) return exams;
    return exams.where((exam) {
      return exam.examType.toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  /// Add new exam
  Future<void> addExam(String examType) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.addExam,
        {
          'examMasterId': 0,
          'examType': examType,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Exam added successfully');
        await loadExams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add exam: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update exam
  Future<void> updateExam(ExamModel examModel, String examType) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateExam,
        {
          'examMasterId': examModel.examMasterId,
          'examType': examType,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Exam updated successfully');
        await loadExams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update exam: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete exam
  Future<void> deleteExam(ExamModel examModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteExam,
        query: {'examMasterId': examModel.examMasterId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Exam deleted successfully');
        await loadExams();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete exam: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }
}


