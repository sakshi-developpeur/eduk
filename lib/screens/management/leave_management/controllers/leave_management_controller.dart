import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/data_modal/leave_model.dart';

class LeaveManagementController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  // Observable lists
  RxList<LeaveModel> leaves = <LeaveModel>[].obs;

  // Search functionality
  RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadLeaves();
  }

  /// Load all leaves
  Future<void> loadLeaves() async {
    try {
      setLoadingState(true);
      final response = await _api.getApi(EndPoints.getAllLeaves);
      
      if (response.statusCode == 200) {
        final List data = response.body?['data'] ?? [];
        leaves.assignAll(data.map((e) => LeaveModel.fromJson(e)).toList());
      } else {
        showErrorMessage(message: 'Failed to load leaves: Status ${response.statusCode}');
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to load leaves: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh leaves list
  Future<void> refreshLeaves() async {
    await loadLeaves();
  }

  /// Get filtered leaves based on search query
  List<LeaveModel> get filteredLeaves {
    if (searchQuery.value.isEmpty) return leaves;
    return leaves.where((leave) {
      return leave.leaveType.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
             leave.noOfDays.toString().contains(searchQuery.value);
    }).toList();
  }

  /// Add new leave
  Future<void> addLeave(String leaveType, int noOfDays, int monthlyPaidLeave) async {
    try {
      setLoadingState(true);
      final response = await _api.postApi(
        EndPoints.addLeave,
        {
          'leaveTypeId': 0,
          'leaveType': leaveType,
          'noOfDays': noOfDays,
          'monthlyPaidLeave': monthlyPaidLeave,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Leave added successfully');
        await loadLeaves();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to add leave: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Update leave
  Future<void> updateLeave(LeaveModel leaveModel, String leaveType, int noOfDays, int monthlyPaidLeave) async {
    try {
      setLoadingState(true);
      final response = await _api.putApiCall(
        EndPoints.updateLeave,
        {
          'leaveTypeId': leaveModel.leaveTypeId,
          'leaveType': leaveType,
          'noOfDays': noOfDays,
          'monthlyPaidLeave': monthlyPaidLeave,
        },
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Leave updated successfully');
        await loadLeaves();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to update leave: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }

  /// Delete leave
  Future<void> deleteLeave(LeaveModel leaveModel) async {
    try {
      setLoadingState(true);
      final response = await _api.deleteReq(
        EndPoints.deleteLeave,
        query: {'leaveId': leaveModel.leaveTypeId.toString()},
      );
      
      if (response.statusCode == 200) {
        showSuccessMessage(message: 'Leave deleted successfully');
        await loadLeaves();
      }
    } catch (e) {
      showErrorMessage(message: 'Failed to delete leave: ${e.toString()}');
    } finally {
      setLoadingState(false);
    }
  }
}


