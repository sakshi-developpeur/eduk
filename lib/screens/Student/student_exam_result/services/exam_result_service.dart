import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/exam_result_models.dart';

class ExamResultService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get student exam results by student ID
  Future<List<ExamResultModel>?> getStudentExamResults(int studentId) async {
    try {
      final response = await _apiRepository.getApi(
        '${EndPoints.getStudentExamResult}/$studentId',
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Exam Result API Response: $data');

        if (data != null && data is List) {
          return data.map((item) => ExamResultModel.fromJson(item)).toList();
        }
      }
      return null;
    } catch (e) {
      print('Error getting student exam results: $e');
      return null;
    }
  }

  /// Get exam result summary from exam results list
  ExamResultSummary getExamResultSummary(List<ExamResultModel> examResults) {
    return ExamResultSummary.fromExamResults(examResults);
  }

  /// Get exam results grouped by exam type
  Map<String, List<ExamResultModel>> groupByExamType(
    List<ExamResultModel> examResults,
  ) {
    Map<String, List<ExamResultModel>> grouped = {};

    for (var result in examResults) {
      if (!grouped.containsKey(result.examType)) {
        grouped[result.examType] = [];
      }
      grouped[result.examType]!.add(result);
    }

    return grouped;
  }

  /// Get latest exam result
  ExamResultModel? getLatestExamResult(List<ExamResultModel> examResults) {
    if (examResults.isEmpty) return null;

    examResults.sort((a, b) => b.resultDate.compareTo(a.resultDate));
    return examResults.first;
  }

  /// Get exam results for a specific date range
  List<ExamResultModel> getExamResultsByDateRange(
    List<ExamResultModel> examResults,
    DateTime startDate,
    DateTime endDate,
  ) {
    return examResults.where((result) {
      final resultDate = DateTime.parse(result.resultDate);
      return resultDate.isAfter(startDate.subtract(const Duration(days: 1))) &&
          resultDate.isBefore(endDate.add(const Duration(days: 1)));
    }).toList();
  }

  /// Get subject-wise performance across all exams
  Map<String, List<SubjectResult>> getSubjectWisePerformance(
    List<ExamResultModel> examResults,
  ) {
    Map<String, List<SubjectResult>> subjectPerformance = {};

    for (var result in examResults) {
      final subjectResults = result.getSubjectResults();

      for (var subjectResult in subjectResults) {
        final subjectName = subjectResult['subjectName'] as String;
        if (!subjectPerformance.containsKey(subjectName)) {
          subjectPerformance[subjectName] = [];
        }
        subjectPerformance[subjectName]!.add(
          SubjectResult.fromMap(subjectResult),
        );
      }
    }

    return subjectPerformance;
  }
}
