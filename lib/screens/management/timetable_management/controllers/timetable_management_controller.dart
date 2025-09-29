import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/data_modal/timetable_model.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/subject_model.dart';
import 'package:venture_edu_pro/data_modal/period_time_model.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';

import 'dart:convert';

class TimetableManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable lists
  RxList<ClassModel> classes = <ClassModel>[].obs;
  RxList<SectionModel> sections = <SectionModel>[].obs;
  RxList<SubjectModel> subjects = <SubjectModel>[].obs;
  RxList<PeriodTimeModel> periods = <PeriodTimeModel>[].obs;
  RxList<TeacherModel> teachers = <TeacherModel>[].obs;

  // Selected values
  Rx<ClassModel?> selectedClass = Rx<ClassModel?>(null);
  Rx<SectionModel?> selectedSection = Rx<SectionModel?>(null);
  Rx<TimetableModel?> currentTimetable = Rx<TimetableModel?>(null);

  // Cached timetable entries
  RxList<CachedTimetableEntry> cachedEntries = <CachedTimetableEntry>[].obs;
  RxString selectedDay = 'Monday'.obs;

  // Days of the week
  final List<String> weekDays = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'
  ];

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
    loadCachedEntries();
  }

  /// Load initial data
  Future<void> loadInitialData() async {
    print('=== LOADING INITIAL DATA ===');
    try {
      await Future.wait([
        loadClasses(),
        loadSubjects(),
        loadPeriods(),
        loadTeachers(),
      ]);
      print('=== INITIAL DATA LOADED ===');
      print('Classes: ${classes.length}');
      print('Subjects: ${subjects.length}');
      print('Periods: ${periods.length}');
      print('Teachers: ${teachers.length}');
    } catch (e) {
      print('Error loading initial data: $e');
    }
  }

  /// Load all classes
  Future<void> loadClasses() async {
    try {
      print('Loading classes...');
      final response = await _api.getApi(EndPoints.getAllClasses);
      print('Classes API response status: ${response.statusCode}');
      final List data = response.body?['data'] ?? [];
      classes.assignAll(data.map((e) => ClassModel.fromJson(e)).toList());
      print('Loaded ${classes.length} classes');
    } catch (e) {
      print('Error loading classes: $e');
      showErrorMessage(message: 'Failed to load classes: ${e.toString()}');
    }
  }

  /// Load sections by class ID
  Future<void> loadSectionsByClass(int classId) async {
    try {
      print('=== LOADING SECTIONS ===');
      print('Class ID: $classId');
      print('Endpoint: ${EndPoints.getSectionsByClassIdForTimetable}');
      setLoadingState(true);
      
      // Add timeout and retry mechanism
      Response? response;
      int retryCount = 0;
      const maxRetries = 3;
      
      while (retryCount < maxRetries) {
        try {
          print('Attempt ${retryCount + 1} of $maxRetries');
          response = await _api.getApi(
            EndPoints.getSectionsByClassIdForTimetable,
            query: {'classId': classId.toString()},
          ).timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout after 30 seconds');
            },
          );
          break; // Success, exit retry loop
        } catch (e) {
          retryCount++;
          print('Attempt $retryCount failed: $e');
          if (retryCount >= maxRetries) {
            rethrow; // Re-throw the last error
          }
          // Wait before retrying
          await Future.delayed(Duration(seconds: retryCount * 2));
        }
      }
      
      if (response == null) {
        throw Exception('Failed to get response after $maxRetries attempts');
      }
      
      print('Sections API response status: ${response.statusCode}');
      print('Sections API response body: ${response.body}');
      print('Response type: ${response.runtimeType}');
      
      if (response.statusCode == 200) {
        // Handle both null response body and valid response body
        if (response.body == null) {
          print('Response body is null, trying fallback');
          await _loadAllSectionsFallback();
          return;
        }
        
        final List data = response.body?['data'] ?? [];
        print('Data received: $data');
        print('Data type: ${data.runtimeType}');
        print('Data length: ${data.length}');
        
        if (data.isNotEmpty) {
          sections.assignAll(data.map((e) => SectionModel.fromJson(e)).toList());
          print('Successfully loaded ${sections.length} sections');
        } else {
          print('No sections found for class ID: $classId, trying fallback');
          await _loadAllSectionsFallback();
        }
      } else if (response.statusCode == 204) {
        print('API returned 204 (No Content), trying fallback');
        await _loadAllSectionsFallback();
      } else {
        print('API returned non-200 status: ${response.statusCode}, trying fallback');
        await _loadAllSectionsFallback();
      }
    } catch (e) {
      print('=== ERROR LOADING SECTIONS ===');
      print('Error type: ${e.runtimeType}');
      print('Error message: $e');
      sections.clear();
      
      // Provide more specific error messages
      String errorMessage = 'Failed to load sections';
      if (e.toString().contains('timeout')) {
        errorMessage = 'Request timeout. Please check your internet connection.';
      } else if (e.toString().contains('communication')) {
        errorMessage = 'Communication error. Please check your internet connection.';
      } else if (e.toString().contains('server')) {
        errorMessage = 'Server error. Please try again later.';
      } else {
        errorMessage = 'Failed to load sections: ${e.toString()}';
      }
      
      // Try to load all sections as fallback
      print('Attempting fallback: loading all sections');
      try {
        await _loadAllSectionsFallback();
        // If fallback succeeds, don't show error message
        print('Fallback succeeded, not showing error message');
        return;
      } catch (fallbackError) {
        print('Fallback also failed: $fallbackError');
        showErrorMessage(message: errorMessage);
      }
    } finally {
      setLoadingState(false);
    }
  }

  /// Fallback method to load all sections
  Future<void> _loadAllSectionsFallback() async {
    try {
      print('Trying fallback: loading all sections');
      final response = await _api.getApi(EndPoints.getAllSections);
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        print('Fallback loaded ${data.length} total sections');
        
        // Filter sections by class ID if possible
        final filteredSections = data.where((section) {
          final sectionClassId = section['classId'];
          final selectedClassId = selectedClass.value?.classId;
          print('Comparing section classId: $sectionClassId with selected classId: $selectedClassId');
          return sectionClassId == selectedClassId;
        }).toList();
        
        print('Found ${filteredSections.length} sections for class ${selectedClass.value?.classId}');
        
        if (filteredSections.isNotEmpty) {
          sections.assignAll(filteredSections.map((e) => SectionModel.fromJson(e)).toList());
          print('Fallback successful: loaded ${sections.length} sections for class ${selectedClass.value?.className}');
        } else {
          print('No sections found for class ${selectedClass.value?.className}, showing all sections');
          // If no filtering possible, load all sections
          sections.assignAll(data.map((e) => SectionModel.fromJson(e)).toList());
          print('Fallback successful: loaded all ${sections.length} sections');
        }
      }
    } catch (e) {
      print('Fallback method failed: $e');
      rethrow;
    }
  }

  /// Load all subjects
  Future<void> loadSubjects() async {
    try {
      final response = await _api.getApi(EndPoints.getAllSubjects);
      final List data = response.body?['data'] ?? [];
      subjects.assignAll(data.map((e) => SubjectModel.fromJson(e)).toList());
      print('Loaded ${subjects.length} subjects');
    } catch (e) {
      print('Error loading subjects: $e');
      showErrorMessage(message: 'Failed to load subjects: ${e.toString()}');
    }
  }

  /// Load all periods
  Future<void> loadPeriods() async {
    try {
      final response = await _api.getApi(EndPoints.getAllPeriods);
      final List data = response.body?['data'] ?? [];
      periods.assignAll(data.map((e) => PeriodTimeModel.fromJson(e)).toList());
      print('Loaded ${periods.length} periods');
    } catch (e) {
      print('Error loading periods: $e');
      showErrorMessage(message: 'Failed to load periods: ${e.toString()}');
    }
  }

  /// Load all teachers
  Future<void> loadTeachers() async {
    try {
      final response = await _api.getApi(EndPoints.getAllTeachers);
      final List data = response.body?['data'] ?? [];
      teachers.assignAll(data.map((e) => TeacherModel.fromJson(e)).toList());
      print('Loaded ${teachers.length} teachers');
    } catch (e) {
      print('Error loading teachers: $e');
      showErrorMessage(message: 'Failed to load teachers: ${e.toString()}');
    }
  }

  /// Load timetable by class and section
  Future<void> loadTimetableByClassSection() async {
    if (selectedClass.value == null || selectedSection.value == null) return;

    try {
      print('=== LOADING TIMETABLE ===');
      print('Class: ${selectedClass.value!.classId}, Section: ${selectedSection.value!.sectionId}');
      print('Endpoint: ${EndPoints.getclassTimetableByClassSection}');
      setLoadingState(true);
      
      // Add timeout and retry mechanism
      Response? response;
      int retryCount = 0;
      const maxRetries = 3;
      
      while (retryCount < maxRetries) {
        try {
          print('Attempt ${retryCount + 1} of $maxRetries');
          response = await _api.getApi(
            EndPoints.getclassTimetableByClassSection,
            query: {
              'classId': selectedClass.value!.classId.toString(),
              'sectionId': selectedSection.value!.sectionId.toString(),
            },
          ).timeout(
            const Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout after 30 seconds');
            },
          );
          break; // Success, exit retry loop
        } catch (e) {
          retryCount++;
          print('Attempt $retryCount failed: $e');
          if (retryCount >= maxRetries) {
            rethrow; // Re-throw the last error
          }
          // Wait before retrying
          await Future.delayed(Duration(seconds: retryCount * 2));
        }
      }
      
      if (response == null) {
        throw Exception('Failed to get response after $maxRetries attempts');
      }

      print('Timetable API response status: ${response.statusCode}');
      print('Timetable API response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = response.body?['data'];
        print('Timetable data received: $data');
        
        if (data != null) {
          if (data is List && data.isNotEmpty) {
            // Handle array response (API returns array with one object)
            print('Parsing timetable data from array...');
            final timetableData = data.first as Map<String, dynamic>;
            currentTimetable.value = TimetableModel.fromJson(timetableData);
          } else if (data is Map<String, dynamic>) {
            // Handle single object response
            print('Parsing timetable data from object...');
            currentTimetable.value = TimetableModel.fromJson(data);
          } else {
            print('Unexpected data format: ${data.runtimeType}');
            currentTimetable.value = null;
            cachedEntries.clear();
            return;
          }
          
          // Convert existing entries to cached entries
          if (currentTimetable.value != null) {
            cachedEntries.assignAll(
              currentTimetable.value!.timetableEntries.map((entry) => 
                CachedTimetableEntry(
                  teacherId: entry.teacherId,
                  teacherName: entry.teacherName,
                  subjectId: entry.subjectId,
                  subjectName: entry.subjectName,
                  periodId: entry.periodId,
                  periodName: entry.periodName,
                  startTime: entry.startTime,
                  endTime: entry.endTime,
                  weekDay: entry.weekDay,
                )
              ).toList()
            );
            print('Loaded ${cachedEntries.length} cached entries');
          }
        } else {
          print('No timetable data found - creating new timetable');
          currentTimetable.value = null;
          cachedEntries.clear();
        }
      }
    } catch (e) {
      print('=== ERROR LOADING TIMETABLE ===');
      print('Error type: ${e.runtimeType}');
      print('Error message: $e');
      
      // Provide more specific error messages
      String errorMessage = 'Failed to load timetable';
      if (e.toString().contains('timeout')) {
        errorMessage = 'Request timeout. Please check your internet connection.';
      } else if (e.toString().contains('communication')) {
        errorMessage = 'Communication error. Please check your internet connection.';
      } else if (e.toString().contains('server')) {
        errorMessage = 'Server error. Please try again later.';
      } else {
        errorMessage = 'Failed to load timetable: ${e.toString()}';
      }
      
      showErrorMessage(message: errorMessage);
    } finally {
      setLoadingState(false);
    }
  }

  /// Select class
  void selectClass(ClassModel? classModel) {
    selectedClass.value = classModel;
    selectedSection.value = null;
    sections.clear();
    currentTimetable.value = null;
    cachedEntries.clear();
    if (classModel != null) {
      loadSectionsByClass(classModel.classId);
    }
  }

  /// Select section
  void selectSection(SectionModel? sectionModel) {
    selectedSection.value = sectionModel;
    currentTimetable.value = null;
    cachedEntries.clear();
    if (sectionModel != null) {
      loadTimetableByClassSection();
    }
  }

  /// Add cached period entry
  void addCachedEntry(CachedTimetableEntry entry) {
    cachedEntries.add(entry);
    saveCachedEntries();
  }

  /// Remove cached entry
  void removeCachedEntry(CachedTimetableEntry entry) {
    cachedEntries.remove(entry);
    saveCachedEntries();
  }

  /// Move period to different day
  void movePeriodToDay(CachedTimetableEntry entry, String newDay) {
    final updatedEntry = CachedTimetableEntry(
      teacherId: entry.teacherId,
      teacherName: entry.teacherName,
      subjectId: entry.subjectId,
      subjectName: entry.subjectName,
      periodId: entry.periodId,
      periodName: entry.periodName,
      startTime: entry.startTime,
      endTime: entry.endTime,
      weekDay: newDay,
    );
    
    cachedEntries.remove(entry);
    cachedEntries.add(updatedEntry);
    saveCachedEntries();
  }

  /// Get entries for specific day
  List<CachedTimetableEntry> getEntriesForDay(String day) {
    return cachedEntries.where((entry) => entry.weekDay == day).toList();
  }

  /// Get total periods count
  int get totalPeriods => cachedEntries.length;

  /// Get periods count for specific day
  int getPeriodsCountForDay(String day) {
    return getEntriesForDay(day).length;
  }

  /// Check if class and section are selected
  bool get isClassSectionSelected => 
      selectedClass.value != null && selectedSection.value != null;

  /// Check if there are cached entries
  bool get hasCachedEntries => cachedEntries.isNotEmpty;

  /// Save cached entries to local storage
  Future<void> saveCachedEntries() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final entriesJson = cachedEntries.map((e) => e.toJson()).toList();
      await prefs.setString('cached_timetable_entries', jsonEncode(entriesJson));
    } catch (e) {
      print('Failed to save cached entries: $e');
    }
  }

  /// Load cached entries from local storage
  Future<void> loadCachedEntries() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final entriesString = prefs.getString('cached_timetable_entries');
      if (entriesString != null) {
        final List<dynamic> entriesJson = jsonDecode(entriesString);
        cachedEntries.assignAll(
          entriesJson.map((e) => CachedTimetableEntry(
            teacherId: e['teacherId'],
            teacherName: e['teacherName'],
            subjectId: e['subjectId'],
            subjectName: e['subjectName'],
            periodId: e['periodId'],
            periodName: e['periodName'],
            startTime: e['startTime'],
            endTime: e['endTime'],
            weekDay: e['weekDay'],
          )).toList()
        );
      }
    } catch (e) {
      print('Failed to load cached entries: $e');
    }
  }

  /// Clear cached entries
  void clearCachedEntries() {
    cachedEntries.clear();
    saveCachedEntries();
  }

  /// Save timetable
  Future<void> saveTimetable() async {
    if (!isClassSectionSelected) {
      showErrorMessage(message: 'Please select class and section');
      return;
    }

    if (cachedEntries.isEmpty) {
      showErrorMessage(message: 'Please add at least one period');
      return;
    }

    try {
      setLoadingState(true);
      
      final requestData = {
        'classId': selectedClass.value!.classId,
        'className': selectedClass.value!.className,
        'sectionId': selectedSection.value!.sectionId,
        'sectionName': selectedSection.value!.sectionName,
        'streamId': 0,
        'streamName': 'Unknown Stream',
        'timetableEntries': cachedEntries.map((e) => e.toJson()).toList(),
      };

      final response = await _api.postApi(
        EndPoints.createTimetable,
        requestData,
      );

      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Timetable saved successfully');
        await loadTimetableByClassSection();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to save timetable: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update timetable
  Future<void> updateTimetable() async {
    if (currentTimetable.value == null) {
      showErrorMessage(message: 'No timetable to update');
      return;
    }

    if (cachedEntries.isEmpty) {
      showErrorMessage(message: 'Please add at least one period');
      return;
    }

    try {
      setLoadingState(true);
      
      final requestData = {
        'classId': selectedClass.value!.classId,
        'className': selectedClass.value!.className,
        'sectionId': selectedSection.value!.sectionId,
        'sectionName': selectedSection.value!.sectionName,
        'streamId': 0,
        'streamName': 'Unknown Stream',
        'timetableEntries': cachedEntries.map((e) => e.toJson()).toList(),
      };

      final response = await _api.putApiCall(
        '${EndPoints.updateTimetable}/${currentTimetable.value!.classTimeTableId}',
        requestData,
      );

      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Timetable updated successfully');
        await loadTimetableByClassSection();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update timetable: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Save or update timetable
  Future<void> saveOrUpdateTimetable() async {
    if (currentTimetable.value == null) {
      await saveTimetable();
    } else {
      await updateTimetable();
    }
  }
}
