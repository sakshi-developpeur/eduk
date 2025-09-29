import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/user_data.dart';
import '../services/exam_result_service.dart';
import '../../../../data_modal/exam_result_models.dart';

class ExamResultController extends BaseController {
  final ExamResultService _examResultService = Get.find<ExamResultService>();

  // Observable variables
  var examResults = <ExamResultModel>[].obs;
  var selectedExamType = 'All'.obs;
  var examResultSummary = Rxn<ExamResultSummary>();
  var groupedResults = <String, List<ExamResultModel>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadExamResults();
  }

  /// Load exam results data
  Future<void> _loadExamResults() async {
    try {
      setLoadingState(true);

      // Get student ID from local storage
      final studentId = UserData().getLoginData.studentId;
      if (studentId == null) {
        print('Student ID not found in local storage');
        return;
      }

      // Fetch exam results data
      final results = await _examResultService.getStudentExamResults(studentId);
      if (results != null) {
        examResults.value = results;
        _updateSummary();
        _updateGroupedResults();
        print('Exam results data loaded successfully');
      } else {
        print('Failed to load exam results data');
      }
    } catch (e) {
      print('Error loading exam results data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh exam results data
  Future<void> refreshExamResults() async {
    await _loadExamResults();
  }

  /// Update exam result summary
  void _updateSummary() {
    examResultSummary.value = _examResultService.getExamResultSummary(
      examResults,
    );
  }

  /// Update grouped results by exam type
  void _updateGroupedResults() {
    groupedResults.value = _examResultService.groupByExamType(examResults);
  }

  /// Filter results by exam type
  List<ExamResultModel> getFilteredResults() {
    if (selectedExamType.value == 'All') {
      return examResults;
    }
    return examResults
        .where((result) => result.examType == selectedExamType.value)
        .toList();
  }

  /// Get available exam types
  List<String> getAvailableExamTypes() {
    Set<String> examTypes = {'All'};
    for (var result in examResults) {
      examTypes.add(result.examType);
    }
    return examTypes.toList();
  }

  /// Select exam type filter
  void selectExamType(String examType) {
    selectedExamType.value = examType;
  }

  /// Get latest exam result
  ExamResultModel? getLatestExamResult() {
    return _examResultService.getLatestExamResult(examResults);
  }

  /// Get student name from exam results
  String getStudentName() {
    if (examResults.isNotEmpty) {
      return examResults.first.studentName ?? 'Student';
    }
    return 'Student';
  }

  /// Get class and section info
  String getClassInfo() {
    if (examResults.isNotEmpty) {
      final result = examResults.first;
      return '${result.className} - ${result.sectionName}';
    }
    return 'Class - Section';
  }

  /// Get total exams count
  int getTotalExams() {
    return examResults.length;
  }

  /// Get average percentage
  double getAveragePercentage() {
    return examResultSummary.value?.averagePercentage ?? 0.0;
  }

  /// Get overall grade
  String getOverallGrade() {
    return examResultSummary.value?.overallGrade ?? 'N/A';
  }

  /// Get grade distribution
  Map<String, int> getGradeDistribution() {
    return examResultSummary.value?.gradeDistribution ?? {};
  }

  /// Get subject-wise performance
  Map<String, List<SubjectResult>> getSubjectWisePerformance() {
    return _examResultService.getSubjectWisePerformance(examResults);
  }

  /// Get exam results for a specific exam type
  List<ExamResultModel> getExamResultsByType(String examType) {
    return examResults.where((result) => result.examType == examType).toList();
  }

  /// Get exam results sorted by date (latest first)
  List<ExamResultModel> getSortedExamResults() {
    List<ExamResultModel> sortedResults = List.from(examResults);
    sortedResults.sort((a, b) => b.resultDate.compareTo(a.resultDate));
    return sortedResults;
  }
}
