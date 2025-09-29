import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/period_time_model.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';

class PeriodTimeManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<PeriodTimeModel> periods = <PeriodTimeModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxBool isFilterVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPeriods();
  }

  /// Load all periods
  Future<void> loadPeriods() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllPeriods);
      final List data = response.body?['data'] ?? [];
      periods.assignAll(data.map((e) => PeriodTimeModel.fromJson(e)).toList());
    } catch (e) {
      showErrorMessage(message: 'Failed to load periods: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh periods list
  Future<void> refreshPeriods() async {
    await loadPeriods();
  }

  /// Get filtered periods based on search query
  List<PeriodTimeModel> get filteredPeriods {
    if (searchQuery.value.isEmpty) {
      return periods;
    }
    return periods.where((period) {
      return period.periodName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             period.startTime.contains(searchQuery.value) ||
             period.endTime.contains(searchQuery.value);
    }).toList();
  }

  /// Add new period
  Future<void> addPeriod(String periodName, String startTime, String endTime) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.createPeriod,
        {
          'periodId': 0,
          'periodName': periodName,
          'startTime': startTime,
          'endTime': endTime,
          'isActive': true,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Period added successfully');
        await loadPeriods();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add period: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update existing period
  Future<void> updatePeriod(PeriodTimeModel periodModel, String periodName, String startTime, String endTime) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updatePeriod,
        {
          'periodId': periodModel.periodId,
          'periodName': periodName,
          'startTime': startTime,
          'endTime': endTime,
          'isActive': periodModel.isActive,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Period updated successfully');
        await loadPeriods();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update period: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete period
  Future<void> deletePeriod(PeriodTimeModel periodModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deletePeriod,
        query: {'periodId': periodModel.periodId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Period deleted successfully');
        await loadPeriods();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete period: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Toggle filter visibility
  void toggleFilter() {
    isFilterVisible.value = !isFilterVisible.value;
  }

  /// Clear search query
  void clearSearch() {
    searchQuery.value = '';
  }
}

