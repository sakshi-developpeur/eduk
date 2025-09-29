import 'package:get/get.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:flutter/material.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/data_modal/fee_model.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;

class FeeManagementController extends GetxController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable variables
  final RxList<FeeModel> fees = <FeeModel>[].obs;
  final RxList<ClassModel> classes = <ClassModel>[].obs;
  final RxList<stream_model.StreamModel> streams = <stream_model.StreamModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadFees();
    loadClasses();
    loadStreams();
  }

  /// Load all fees
  Future<void> loadFees() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllFees);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        fees.assignAll(data.map((e) => FeeModel.fromJson(e)).toList());
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load fees: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load all classes
  Future<void> loadClasses() async {
    try {
      final response = await _api.getApi(EndPoints.getAllClasses);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        classes.assignAll(data.map((e) => ClassModel.fromJson(e)).toList());
      }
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

  /// Get filtered fees based on search query
  List<FeeModel> get filteredFees {
    if (searchQuery.value.isEmpty) return fees;
    return fees.where((fee) {
      final className = _getClassName(fee.classId);
      final streamName = _getStreamName(fee.streamId);
      return className.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             streamName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             fee.tuitionFee.toString().contains(searchQuery.value) ||
             fee.examFee.toString().contains(searchQuery.value);
    }).toList();
  }

  String _getClassName(int classId) {
    try {
      final classModel = classes.firstWhere((c) => c.classId == classId);
      return classModel.className;
    } catch (e) {
      return 'N/A';
    }
  }

  String _getStreamName(int streamId) {
    try {
      final streamModel = streams.firstWhere((s) => s.streamId == streamId);
      return streamModel.streamName;
    } catch (e) {
      return 'N/A';
    }
  }

  /// Add new fee
  Future<void> addFee(int classId, int streamId, double tuitionFee, double examFee) async {
    try {
      setLoadingState(true);
      final selectedClass = classes.firstWhere((c) => c.classId == classId);
      final selectedStream = streams.firstWhere((s) => s.streamId == streamId);
      
      final response = await _api.postApi(
        EndPoints.createFee,
        {
          'feeMasterId': 0,
          'tuitionFee': tuitionFee,
          'examFee': examFee,
          'streamId': streamId,
          'classId': classId,
          'className': selectedClass.className,
          'streamName': selectedStream.streamName,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Fee added successfully');
        await loadFees();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add fee: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing fee
  Future<void> updateFee(FeeModel feeModel, int classId, int streamId, double tuitionFee, double examFee) async {
    try {
      setLoadingState(true);
      final selectedClass = classes.firstWhere((c) => c.classId == classId);
      final selectedStream = streams.firstWhere((s) => s.streamId == streamId);
      
      final response = await _api.putApiCall(
        EndPoints.updateFee,
        {
          'feeMasterId': feeModel.feeMasterId,
          'tuitionFee': tuitionFee,
          'examFee': examFee,
          'streamId': streamId,
          'classId': classId,
          'className': selectedClass.className,
          'streamName': selectedStream.streamName,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Fee updated successfully');
        await loadFees();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update fee: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete fee
  Future<void> deleteFee(FeeModel feeModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteFee,
        query: {'feeMasterId': feeModel.feeMasterId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Fee deleted successfully');
        await loadFees();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete fee: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Set loading state
  void setLoadingState(bool loading) {
    isLoading.value = loading;
  }

  /// Show success message
  void showSuccessMessage({required String message}) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFF10B981),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  /// Show error message
  void showErrorMessage({required String message}) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: const Color(0xFFEF4444),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }
}
