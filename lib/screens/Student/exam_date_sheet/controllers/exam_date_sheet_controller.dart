import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/exam_date_sheet_models.dart';
import '../services/exam_date_sheet_service.dart';

class ExamDateSheetController extends BaseController {
  final ExamDateSheetService _examDateSheetService = ExamDateSheetService();

  // Observable variables
  final RxList<ExamDateSheetModel> examList = <ExamDateSheetModel>[].obs;
  final Rx<ExamDateSheetSummary?> examSummary = Rx<ExamDateSheetSummary?>(null);
  final RxString selectedExamType = ''.obs;
  final RxString selectedSubject = ''.obs;
  final RxList<String> examTypes = <String>[].obs;
  final RxList<String> subjects = <String>[].obs;
  final RxBool showScheduledOnly = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadExamDateSheet();
    print('ExamDateSheetController onInit');
  }

  /// Load exam date sheet data
  Future<void> _loadExamDateSheet() async {
    try {
      setLoadingState(true);
      final exams = await _examDateSheetService.getExamDateSheet();
      examList.assignAll(exams);

      // Update summary
      examSummary.value = ExamDateSheetSummary.fromExamList(exams);

      // Update exam types list
      final uniqueExamTypes = exams
          .map((exam) => exam.examType)
          .toSet()
          .toList();
      uniqueExamTypes.sort();
      examTypes.assignAll(uniqueExamTypes);

      // Update subjects list
      final uniqueSubjects = exams
          .expand((exam) => exam.data.map((subject) => subject.subjectName))
          .toSet()
          .toList();
      uniqueSubjects.sort();
      subjects.assignAll(uniqueSubjects);

      print('Loaded ${exams.length} exam date sheets');
    } catch (e) {
      print('Error loading exam date sheet: $e');
      showErrorMessage(
        message: 'Failed to load exam date sheet: ${e.toString()}',
      );
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh exam date sheet data
  Future<void> refreshExamDateSheet() async {
    await _loadExamDateSheet();
  }

  /// Filter exams by exam type
  void filterByExamType(String examType) {
    selectedExamType.value = examType;
    if (examType == 'All' || examType.isEmpty) {
      _loadExamDateSheet();
    } else {
      _loadFilteredExams();
    }
  }

  /// Filter exams by subject
  void filterBySubject(String subject) {
    selectedSubject.value = subject;
    if (subject == 'All' || subject.isEmpty) {
      _loadExamDateSheet();
    } else {
      _loadFilteredExams();
    }
  }

  /// Toggle scheduled only view
  void toggleScheduledOnly() {
    showScheduledOnly.value = !showScheduledOnly.value;
    _loadFilteredExams();
  }

  /// Load filtered exams based on current filters
  Future<void> _loadFilteredExams() async {
    try {
      setLoadingState(true);
      List<ExamDateSheetModel> filteredExams = [];

      // Get all exams first
      filteredExams = await _examDateSheetService.getExamDateSheet();

      // Apply exam type filter
      if (selectedExamType.value != 'All' &&
          selectedExamType.value.isNotEmpty) {
        filteredExams = filteredExams
            .where((exam) => exam.examType == selectedExamType.value)
            .toList();
      }

      // Apply subject filter
      if (selectedSubject.value != 'All' && selectedSubject.value.isNotEmpty) {
        filteredExams = filteredExams
            .where(
              (exam) => exam.data.any(
                (subject) => subject.subjectName == selectedSubject.value,
              ),
            )
            .toList();
      }

      // Apply scheduled only filter
      if (showScheduledOnly.value) {
        filteredExams = filteredExams
            .where((exam) => exam.hasScheduledSubjects)
            .toList();
      }

      examList.assignAll(filteredExams);
      examSummary.value = ExamDateSheetSummary.fromExamList(filteredExams);
    } catch (e) {
      print('Error loading filtered exams: $e');
      showErrorMessage(message: 'Failed to filter exams: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Clear all filters
  void clearFilters() {
    selectedExamType.value = 'All';
    selectedSubject.value = 'All';
    showScheduledOnly.value = false;
    _loadExamDateSheet();
  }

  /// Get exams by type
  List<ExamDateSheetModel> getExamsByType(String examType) {
    return examList.where((exam) => exam.examType == examType).toList();
  }

  /// Get scheduled subjects from all exams
  List<ExamSubjectModel> getScheduledSubjects() {
    final scheduledSubjects = <ExamSubjectModel>[];
    for (var exam in examList) {
      scheduledSubjects.addAll(exam.getScheduledSubjects());
    }

    // Sort by exam date
    scheduledSubjects.sort((a, b) {
      if (a.examDate == null && b.examDate == null) return 0;
      if (a.examDate == null) return 1;
      if (b.examDate == null) return -1;
      return a.examDate!.compareTo(b.examDate!);
    });

    return scheduledSubjects;
  }

  /// Get today's exams
  List<ExamSubjectModel> getTodaysExams() {
    return getScheduledSubjects().where((subject) => subject.isToday).toList();
  }

  /// Get upcoming exams
  List<ExamSubjectModel> getUpcomingExams() {
    return getScheduledSubjects()
        .where((subject) => subject.isUpcoming)
        .toList();
  }

  /// Get exam types for filter
  List<String> get examTypeFilterOptions {
    List<String> options = ['All'];
    options.addAll(examTypes);
    return options;
  }

  /// Get subjects for filter
  List<String> get subjectFilterOptions {
    List<String> options = ['All'];
    options.addAll(subjects);
    return options;
  }

  /// Check if there are any exams
  bool get hasExams => examList.isNotEmpty;

  /// Check if there are scheduled subjects
  bool get hasScheduledSubjects => getScheduledSubjects().isNotEmpty;

  /// Check if there are today's exams
  bool get hasTodaysExams => getTodaysExams().isNotEmpty;

  /// Get total exams count
  int get totalExamsCount => examList.length;

  /// Get filtered exams count
  int get filteredExamsCount => examList.length;

  /// Get exam summary text for display
  String get examSummaryText {
    if (examSummary.value == null) return 'No exam data';

    final summary = examSummary.value!;
    return '${summary.totalExams} exams • ${summary.scheduledSubjects} scheduled • ${summary.unscheduledSubjects} unscheduled';
  }

  /// Get exam date range for display
  String? getExamDateRange() {
    final scheduledSubjects = getScheduledSubjects();
    if (scheduledSubjects.isEmpty) return null;

    final dates = scheduledSubjects
        .where((subject) => subject.examDate != null)
        .map((subject) => DateTime.parse(subject.examDate!))
        .toList();

    if (dates.isEmpty) return null;

    dates.sort();
    final startDate = dates.first;
    final endDate = dates.last;

    if (startDate.year == endDate.year && startDate.month == endDate.month) {
      return '${startDate.day} - ${endDate.day} ${_getMonthName(startDate.month)} ${startDate.year}';
    } else {
      return '${startDate.day}/${startDate.month}/${startDate.year} - ${endDate.day}/${endDate.month}/${endDate.year}';
    }
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}

