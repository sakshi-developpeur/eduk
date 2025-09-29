import 'package:get/get.dart';
import 'package:venture_edu_pro/data_modal/student_student_modals.dart';
import '../../../../core/base/baseController.dart';
import '../services/homework_service.dart';

class HomeworkController extends BaseController {
  final HomeworkService _homeworkService = HomeworkService();

  // Observable variables
  final RxList<HomeworkModel> homeworkList = <HomeworkModel>[].obs;
  final Rx<HomeworkSummary?> homeworkSummary = Rx<HomeworkSummary?>(null);
  final RxString selectedSubject = ''.obs;
  final RxString selectedFilter = 'All'.obs;
  final RxList<String> subjects = <String>[].obs;
  // Remove this line as BaseController already has isLoading

  @override
  void onInit() {
    super.onInit();
    _loadHomework();
    print('HomeworkController onInit');
  }

  /// Load homework data
  Future<void> _loadHomework() async {
    try {
      setLoadingState(true);
      final homework = await _homeworkService.getHomeworkByClassSection();
      homeworkList.assignAll(homework);

      // Update summary
      homeworkSummary.value = HomeworkSummary.fromHomeworkList(homework);

      // Update subjects list
      final uniqueSubjects = homework
          .map((h) => h.subjectName)
          .toSet()
          .toList();
      uniqueSubjects.sort();
      subjects.assignAll(uniqueSubjects);

      print('Loaded ${homework.length} homework items');
    } catch (e) {
      print('Error loading homework: $e');
      showErrorMessage(message: 'Failed to load homework: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh homework data
  Future<void> refreshHomework() async {
    await _loadHomework();
  }

  /// Filter homework by subject
  void filterBySubject(String subject) {
    selectedSubject.value = subject;
    if (subject == 'All' || subject.isEmpty) {
      _loadHomework();
    } else {
      _loadFilteredHomework();
    }
  }

  /// Filter homework by status
  void filterByStatus(String status) {
    selectedFilter.value = status;
    _loadFilteredHomework();
  }

  /// Load filtered homework based on current filters
  Future<void> _loadFilteredHomework() async {
    try {
      setLoadingState(true);
      List<HomeworkModel> filteredHomework = [];

      // Get homework based on subject filter
      if (selectedSubject.value == 'All' || selectedSubject.value.isEmpty) {
        filteredHomework = await _homeworkService.getHomeworkByClassSection();
      } else {
        filteredHomework = await _homeworkService.getHomeworkBySubject(
          selectedSubject.value,
        );
      }

      // Apply status filter
      switch (selectedFilter.value) {
        case 'Due Today':
          filteredHomework = filteredHomework
              .where((h) => h.isDueToday)
              .toList();
          break;
        case 'Overdue':
          filteredHomework = filteredHomework
              .where((h) => h.isOverdue)
              .toList();
          break;
        case 'Upcoming':
          filteredHomework = filteredHomework
              .where((h) => !h.isDueToday && !h.isOverdue)
              .toList();
          break;
        case 'All':
        default:
          // No additional filtering
          break;
      }

      homeworkList.assignAll(filteredHomework);
      homeworkSummary.value = HomeworkSummary.fromHomeworkList(
        filteredHomework,
      );
    } catch (e) {
      print('Error loading filtered homework: $e');
      showErrorMessage(message: 'Failed to filter homework: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Clear all filters
  void clearFilters() {
    selectedSubject.value = 'All';
    selectedFilter.value = 'All';
    _loadHomework();
  }

  /// Get homework by priority
  List<HomeworkModel> getHomeworkByPriority(String priority) {
    return homeworkList
        .where((homework) => homework.priority == priority)
        .toList();
  }

  /// Get homework due today
  List<HomeworkModel> get homeworkDueToday {
    return homeworkList.where((homework) => homework.isDueToday).toList();
  }

  /// Get overdue homework
  List<HomeworkModel> get overdueHomework {
    return homeworkList.where((homework) => homework.isOverdue).toList();
  }

  /// Get upcoming homework
  List<HomeworkModel> get upcomingHomework {
    return homeworkList
        .where((homework) => !homework.isDueToday && !homework.isOverdue)
        .toList();
  }

  /// Get homework with content
  List<HomeworkModel> get homeworkWithContent {
    return homeworkList.where((homework) => homework.hasContent).toList();
  }

  /// Get homework by subject
  List<HomeworkModel> getHomeworkBySubject(String subjectName) {
    return homeworkList
        .where(
          (homework) =>
              homework.subjectName.toLowerCase() == subjectName.toLowerCase(),
        )
        .toList();
  }

  /// Get subject statistics
  Map<String, int> get subjectStatistics {
    Map<String, int> stats = {};
    for (var homework in homeworkList) {
      stats[homework.subjectName] = (stats[homework.subjectName] ?? 0) + 1;
    }
    return stats;
  }

  /// Get priority statistics
  Map<String, int> get priorityStatistics {
    Map<String, int> stats = {};
    for (var homework in homeworkList) {
      stats[homework.priority] = (stats[homework.priority] ?? 0) + 1;
    }
    return stats;
  }

  /// Check if there are any homework items
  bool get hasHomework => homeworkList.isNotEmpty;

  /// Check if there are overdue homework items
  bool get hasOverdueHomework => overdueHomework.isNotEmpty;

  /// Check if there are homework items due today
  bool get hasHomeworkDueToday => homeworkDueToday.isNotEmpty;

  /// Get total homework count
  int get totalHomeworkCount => homeworkList.length;

  /// Get filtered homework count
  int get filteredHomeworkCount => homeworkList.length;

  /// Get homework summary for display
  String get homeworkSummaryText {
    if (homeworkSummary.value == null) return 'No homework data';

    final summary = homeworkSummary.value!;
    return '${summary.totalHomework} assignments • ${summary.dueToday} due today • ${summary.overdue} overdue';
  }

  /// Get subject filter options
  List<String> get subjectFilterOptions {
    List<String> options = ['All'];
    // Remove duplicates and add unique subjects
    final uniqueSubjects = subjects.toSet().toList();
    uniqueSubjects.sort();
    options.addAll(uniqueSubjects);
    return options;
  }

  /// Get status filter options
  List<String> get statusFilterOptions {
    return ['All', 'Due Today', 'Overdue', 'Upcoming'];
  }
}
