import 'package:get/get.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../services/leave_manager_service.dart';

class LeaveManagerController extends BaseController {
  final LeaveManagerService _leaveService = LeaveManagerService();

  // Observable variables
  final RxList<LeaveModel> allLeaves = <LeaveModel>[].obs;
  final RxList<LeaveModel> filteredLeaves = <LeaveModel>[].obs;
  final RxList<LeaveModel> displayedLeaves = <LeaveModel>[].obs;

  // Search and filter
  final RxString searchQuery = ''.obs;
  final RxString selectedStatus = 'All'.obs;
  final RxString selectedSortBy = 'Date'.obs;

  // Loading states
  final RxBool isLoadingLeaves = false.obs;

  // Statistics
  final RxMap<String, dynamic> statistics = <String, dynamic>{}.obs;

  // Filter options
  final List<String> statusOptions = ['All', 'Pending', 'Approved', 'Rejected'];
  final List<String> sortOptions = ['Date', 'Status', 'Teacher', 'Duration'];

  @override
  void onInit() {
    super.onInit();
    _loadLeaves();
  }

  /// Load all teacher leaves
  Future<void> _loadLeaves() async {
    try {
      isLoadingLeaves.value = true;
      final leavesList = await _leaveService.getAllTeacherLeaves();
      allLeaves.assignAll(leavesList);
      _applyFilters();
      _updateStatistics();
    } catch (e) {
      print('Error loading leaves: $e');
      Get.snackbar('Error', 'Failed to load leave requests');
    } finally {
      isLoadingLeaves.value = false;
    }
  }

  /// Refresh leave data
  Future<void> refreshLeaves() async {
    await _loadLeaves();
  }

  /// Search leaves
  void searchLeaves(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by status
  void filterByStatus(String status) {
    selectedStatus.value = status;
    _applyFilters();
  }

  /// Sort leaves
  void sortLeaves(String sortBy) {
    selectedSortBy.value = sortBy;
    _applyFilters();
  }

  /// Apply all filters and sorting
  void _applyFilters() {
    // Start with all leaves
    List<LeaveModel> result = List.from(allLeaves);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      result = _leaveService.searchLeaves(result, searchQuery.value);
    }

    // Apply status filter
    if (selectedStatus.value != 'All') {
      result = _leaveService.filterLeavesByStatus(result, selectedStatus.value);
    }

    // Apply sorting
    result = _leaveService.sortLeaves(result, selectedSortBy.value);

    filteredLeaves.assignAll(result);
    displayedLeaves.assignAll(result);
  }

  /// Update leave statistics
  void _updateStatistics() {
    final stats = _leaveService.getLeaveStatistics(allLeaves);
    statistics.assignAll(stats);
  }

  /// Update leave status
  Future<void> updateLeaveStatus({
    required int leaveId,
    required String status,
  }) async {
    try {
      setLoadingState(true);
      final success = await _leaveService.updateLeaveStatus(
        leaveId: leaveId,
        status: status,
      );

      if (success) {
        // Update local data
        final leaveIndex = allLeaves.indexWhere(
          (leave) => leave.leaveId == leaveId,
        );
        if (leaveIndex != -1) {
          // Create a new LeaveModel with updated status
          final updatedLeave = LeaveModel(
            leaveId: allLeaves[leaveIndex].leaveId,
            teacherId: allLeaves[leaveIndex].teacherId,
            status: status,
            fromDate: allLeaves[leaveIndex].fromDate,
            toDate: allLeaves[leaveIndex].toDate,
            noOfDays: allLeaves[leaveIndex].noOfDays,
            teacherName: allLeaves[leaveIndex].teacherName,
            reason: allLeaves[leaveIndex].reason,
            leaveType: allLeaves[leaveIndex].leaveType,
            requestDate: allLeaves[leaveIndex].requestDate,
            leaveTypeId: allLeaves[leaveIndex].leaveTypeId,
          );
          allLeaves[leaveIndex] = updatedLeave;
          _applyFilters();
          _updateStatistics();
        }

        showSuccessMessage(message: 'Leave status updated to $status');
      } else {
        showErrorMessage(message: 'Failed to update leave status');
      }
    } catch (e) {
      print('Error updating leave status: $e');
      showErrorMessage(message: 'Failed to update leave status');
    } finally {
      setLoadingState(false);
    }
  }

  /// Get status color
  String getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return 'success';
      case 'pending':
        return 'warning';
      case 'rejected':
        return 'error';
      default:
        return 'secondary';
    }
  }

  /// Get status icon
  String getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return 'check_circle_rounded';
      case 'pending':
        return 'schedule_rounded';
      case 'rejected':
        return 'cancel_rounded';
      default:
        return 'help_rounded';
    }
  }

  /// Clear all filters
  void clearFilters() {
    searchQuery.value = '';
    selectedStatus.value = 'All';
    selectedSortBy.value = 'Date';
    _applyFilters();
  }

  /// Get filtered count
  int get filteredCount => filteredLeaves.length;

  /// Get total count
  int get totalCount => allLeaves.length;
}
