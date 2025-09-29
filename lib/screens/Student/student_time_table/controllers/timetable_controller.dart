import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/student_models.dart';
import '../../../../data_modal/timetable_models.dart';
import '../services/timetable_service.dart';

class TimetableController extends BaseController {
  final TimetableService _timetableService = TimetableService();

  // Observable variables
  var student = Rxn<StudentModel>();
  var timetable = Rxn<TimetableModel>();
  var timetableDays = <TimetableDay>[].obs;
  var selectedDayIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadTimetableData();
  }

  /// Load timetable data
  Future<void> _loadTimetableData() async {
    try {
      setLoadingState(true);

      // Get student ID from local storage (you may need to adjust this based on your storage implementation)
      final studentId = UserData().getLoginData.studentId;

      final data = await _timetableService.getStudentTimetable(studentId ?? 0);

      if (data != null) {
        student.value = data['student'];
        timetable.value = data['timetable'];
        _organizeTimetableByDays();
      }
    } catch (e) {
      print('Error loading timetable data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Organize timetable entries by days
  void _organizeTimetableByDays() {
    if (timetable.value == null) return;

    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final today = DateTime.now().weekday;

    timetableDays.clear();

    for (int i = 0; i < days.length; i++) {
      final dayName = days[i];
      final dayEntries =
          timetable.value!.timetableEntries
              .where((entry) => entry.weekDay == dayName)
              .toList()
            ..sort((a, b) => a.startTime.compareTo(b.startTime));

      timetableDays.add(
        TimetableDay(
          dayName: dayName,
          entries: dayEntries,
          isToday: i == today - 1, // Monday = 1, so subtract 1 for index
        ),
      );
    }

    // Set today as selected by default
    selectedDayIndex.value = today - 1;
  }

  /// Select a specific day
  void selectDay(int index) {
    selectedDayIndex.value = index;
  }

  /// Get current day entries
  List<TimetableEntry> get currentDayEntries {
    if (selectedDayIndex.value < timetableDays.length) {
      return timetableDays[selectedDayIndex.value].entries;
    }
    return [];
  }

  /// Get current day name
  String get currentDayName {
    if (selectedDayIndex.value < timetableDays.length) {
      return timetableDays[selectedDayIndex.value].dayName;
    }
    return 'Monday';
  }

  /// Refresh timetable data
  Future<void> refreshTimetable() async {
    await _loadTimetableData();
  }

  /// Get student class info
  String get studentClassInfo {
    if (student.value != null) {
      return '${student.value!.className} - ${student.value!.sectionName}';
    }
    return '';
  }

  /// Get student name
  String get studentName {
    if (student.value != null) {
      return '${student.value!.firstName} ${student.value!.lastName}';
    }
    return '';
  }
}
