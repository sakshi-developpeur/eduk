import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/data_modal/class_subject_model.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/subject_model.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;

class ClassSubjectManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable lists
  RxList<ClassSubjectModel> classSubjects = <ClassSubjectModel>[].obs;
  RxList<ClassModel> classes = <ClassModel>[].obs;
  RxList<stream_model.StreamModel> streams = <stream_model.StreamModel>[].obs;
  RxList<SubjectModel> subjects = <SubjectModel>[].obs;

  // Search functionality
  RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadClassSubjects();
    loadClasses();
    loadStreams();
    loadSubjects();
  }

  /// Load all class subjects
  Future<void> loadClassSubjects() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllClassSubjects);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        classSubjects.assignAll(data.map((e) => ClassSubjectModel.fromJson(e)).toList());
      } else {
        showErrorMessage(message: 'Failed to load class subjects: Status ${response.statusCode}');
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load class subjects: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh class subjects list
  Future<void> refreshClassSubjects() async {
    await loadClassSubjects();
    await loadClasses();
    await loadStreams();
    await loadSubjects();
  }

  /// Load all classes
  Future<void> loadClasses() async {
    try {
      final response = await _api.getApi(EndPoints.getAllClasses);
      final List data = response.body?['data'] ?? [];
      classes.assignAll(data.map((e) => ClassModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load classes: ${e.toString()}');
    }
  }

  /// Load all streams
  Future<void> loadStreams() async {
    try {
      final response = await _api.getApi(EndPoints.getAllStreams);
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        streams.assignAll(data.map((e) => stream_model.StreamModel.fromJson(e)).toList());
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load streams: ${e.toString()}');
    }
  }

  /// Load all subjects
  Future<void> loadSubjects() async {
    try {
      final response = await _api.getApi(EndPoints.getAllSubjects);
      final List data = response.body?['data'] ?? [];
      subjects.assignAll(data.map((e) => SubjectModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load subjects: ${e.toString()}');
    }
  }

  /// Get filtered class subjects based on search query
  List<ClassSubjectModel> get filteredClassSubjects {
    if (searchQuery.value.isEmpty) return classSubjects;
    return classSubjects.where((classSubject) {
      return classSubject.className.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             classSubject.streamName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             classSubject.subjectName.any((subject) => 
               subject.toLowerCase().contains(searchQuery.value.toLowerCase()));
    }).toList();
  }

  /// Add new class subject
  Future<void> addClassSubject(int classId, int streamId, List<int> subjectIds, String className, String streamName, List<String> subjectNames) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.saveClassSubject,
        {
          'classSubjectId': 0,
          'classId': classId,
          'streamId': streamId,
          'subjectId': subjectIds,
          'className': className,
          'streamName': streamName,
          'subjectName': subjectNames,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class subjects added successfully');
        await loadClassSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add class subjects: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update class subject
  Future<void> updateClassSubject(ClassSubjectModel classSubjectModel, int classId, int streamId, List<int> subjectIds, String className, String streamName, List<String> subjectNames) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateClassSubject,
        {
          'classSubjectId': classSubjectModel.classSubjectId,
          'classId': classId,
          'streamId': streamId,
          'subjectId': subjectIds,
          'className': className,
          'streamName': streamName,
          'subjectName': subjectNames,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class subjects updated successfully');
        await loadClassSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update class subjects: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete class subject
  Future<void> deleteClassSubject(ClassSubjectModel classSubjectModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteClassSubject,
        query: {'classSubjectId': classSubjectModel.classSubjectId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Class subjects deleted successfully');
        await loadClassSubjects();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete class subjects: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }
}
