import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/teacher_timetable_models.dart';
import '../../../../app_manager/user_data.dart';
import '../services/teacher_timetable_service.dart';

class TeacherTimetableController extends BaseController {
  final TeacherTimetableService _service = Get.find<TeacherTimetableService>();

  // Observable variables
  final Rx<TeacherTimetableWeek?> weeklyTimetable = Rx<TeacherTimetableWeek?>(
    null,
  );
  final RxList<TeacherTimetableEntry> todaySchedule =
      <TeacherTimetableEntry>[].obs;
  final RxList<TeacherTimetableEntry> selectedDaySchedule =
      <TeacherTimetableEntry>[].obs;
  final RxMap<String, int> timetableStats = <String, int>{}.obs;

  // UI state
  final RxString selectedDay = ''.obs;
  final RxInt selectedDayIndex = 0.obs;
  final RxBool isRefreshing = false.obs;

  // Days of the week
  final List<String> weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  // Teacher info
  String get teacherName =>
      UserData().getTeacherProfileData.firstName ?? 'Teacher';
 

  @override
  void onInit() {
    super.onInit();
    _setInitialDay();
    loadTimetableData();
  }

  /// Set initial day to today
  void _setInitialDay() {
    final today = DateTime.now().weekday - 1; // Convert to 0-based index
    selectedDayIndex.value = today;
    selectedDay.value = weekDays[today];
  }

  /// Load all timetable data
  Future<void> loadTimetableData() async {
    try {
      setLoadingState(true);

      await Future.wait([
        _loadWeeklyTimetable(),
        _loadTodaySchedule(),
        _loadTimetableStats(),
      ]);

      _loadSelectedDaySchedule();
    } catch (e) {
      print('Error loading timetable data: $e');
      showErrorMessage(message: 'Failed to load timetable data');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load weekly timetable
  Future<void> _loadWeeklyTimetable() async {
    final timetable = await _service.getTeacherWeeklyTimetable(
      
    );
    weeklyTimetable.value = timetable;
  }

  /// Load today's schedule
  Future<void> _loadTodaySchedule() async {
    final schedule = await _service.getTodaySchedule();
    todaySchedule.assignAll(schedule);
  }

  /// Load timetable statistics
  Future<void> _loadTimetableStats() async {
    final stats = await _service.getTeacherTimetableStats();
    timetableStats.assignAll(stats);
  }

  /// Load schedule for selected day
  void _loadSelectedDaySchedule() {
    if (weeklyTimetable.value != null) {
      final daySchedule = weeklyTimetable.value!.getEntriesForDay(
        selectedDay.value,
      );
      selectedDaySchedule.assignAll(daySchedule);
    }
  }

  /// Select a specific day
  void selectDay(int index) {
    if (index >= 0 && index < weekDays.length) {
      selectedDayIndex.value = index;
      selectedDay.value = weekDays[index];
      _loadSelectedDaySchedule();
    }
  }

  /// Refresh timetable data
  Future<void> refreshTimetable() async {
    isRefreshing.value = true;
    await loadTimetableData();
    isRefreshing.value = false;
    showSuccessMessage(message: 'Timetable refreshed successfully');
  }

  /// Get schedule for a specific day
  List<TeacherTimetableEntry> getScheduleForDay(String day) {
    return weeklyTimetable.value?.getEntriesForDay(day) ?? [];
  }

  /// Check if teacher has classes today
  bool get hasClassesToday => todaySchedule.isNotEmpty;

  /// Get current period information
  TeacherTimetableEntry? get currentPeriod {
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    for (final entry in todaySchedule) {
      if (entry.hasValidTime &&
          entry.startTime != null &&
          entry.endTime != null &&
          currentTime.compareTo(entry.startTime!) >= 0 &&
          currentTime.compareTo(entry.endTime!) <= 0) {
        return entry;
      }
    }
    return null;
  }

  /// Get next period information
  TeacherTimetableEntry? get nextPeriod {
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    for (final entry in todaySchedule) {
      if (entry.hasValidTime &&
          entry.startTime != null &&
          currentTime.compareTo(entry.startTime!) < 0) {
        return entry;
      }
    }
    return null;
  }

  /// Get day name for index
  String getDayName(int index) {
    return index >= 0 && index < weekDays.length ? weekDays[index] : '';
  }

  /// Check if day has schedule
  bool hasScheduleForDay(String day) {
    return weeklyTimetable.value?.getEntriesForDay(day).isNotEmpty ?? false;
  }

  /// Get class count for day
  int getClassCountForDay(String day) {
    return weeklyTimetable.value?.getEntriesForDay(day).length ?? 0;
  }

  /// Sort schedule entries by time
  List<TeacherTimetableEntry> getSortedSchedule(
    List<TeacherTimetableEntry> entries,
  ) {
    final sorted = List<TeacherTimetableEntry>.from(entries);
    sorted.sort((a, b) {
      if (a.hasValidTime && b.hasValidTime) {
        return a.startTime!.compareTo(b.startTime!);
      } else if (a.hasValidTime) {
        return -1;
      } else if (b.hasValidTime) {
        return 1;
      }
      return 0;
    });
    return sorted;
  }

  /// Get formatted stats
  String get totalClassesText =>
      '${timetableStats['totalClasses'] ?? 0} Classes';
  String get uniqueSubjectsText =>
      '${timetableStats['uniqueSubjects'] ?? 0} Subjects';
  String get uniqueClassesText =>
      '${timetableStats['uniqueClasses'] ?? 0} Different Classes';
  String get workingDaysText =>
      '${timetableStats['workingDays'] ?? 0} Working Days';
}
