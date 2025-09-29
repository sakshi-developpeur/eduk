import 'package:get/get.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../../core/base/baseController.dart';
import '../../../../data_modal/notice_models.dart';
import '../services/notice_service.dart';

class NoticeController extends BaseController {
  final NoticeService _noticeService = NoticeService();

  // Observable variables
  final RxList<NoticeModel> allNotices = <NoticeModel>[].obs;
  final RxList<NoticeModel> filteredNotices = <NoticeModel>[].obs;
  final RxList<NoticeModel> displayedNotices = <NoticeModel>[].obs;

  // Search and filter
  final RxString searchQuery = ''.obs;
  final RxString selectedStatus = 'All'.obs;
  final RxString selectedSortBy = 'Date'.obs;

  // Loading states
  final RxBool isDeletingNotice = false.obs;

  // Statistics
  final RxMap<String, dynamic> statistics = <String, dynamic>{}.obs;

  // Filter options
  final List<String> statusOptions = ['All', 'Approved', 'Rejected', 'Pending'];
  final List<String> sortOptions = ['Date', 'Status', 'Title'];

  @override
  void onInit() {
    super.onInit();
    _loadNotices();
  }

  /// Load all notices
  Future<void> _loadNotices() async {
    try {
      setLoadingState(true);
      final noticesList = await _noticeService.getAllNotices();
      allNotices.assignAll(noticesList);
      _applyFilters();
      _updateStatistics();
    } catch (e) {
      print('Error loading notices: $e');
      showErrorMessage(message: 'Failed to load notices');
    } finally {
      setLoadingState(false);
    }
  }

  /// Refresh notice data
  Future<void> refreshNotices() async {
    await _loadNotices();
  }

  /// Search notices
  void searchNotices(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// Filter by status
  void filterByStatus(String status) {
    selectedStatus.value = status;
    _applyFilters();
  }

  /// Sort notices
  void sortNotices(String sortBy) {
    selectedSortBy.value = sortBy;
    _applyFilters();
  }

  /// Apply filters and search
  void _applyFilters() {
    List<NoticeModel> filtered = List.from(allNotices);

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      filtered = filtered.where((notice) {
        final title = notice.title?.toLowerCase() ?? '';
        final content = notice.content?.toLowerCase() ?? '';
        final query = searchQuery.value.toLowerCase();
        return title.contains(query) || content.contains(query);
      }).toList();
    }

    // Apply status filter
    if (selectedStatus.value != 'All') {
      filtered = filtered.where((notice) {
        final status = notice.statusDisplay.toLowerCase();
        final selected = selectedStatus.value.toLowerCase();
        return status == selected;
      }).toList();
    }

    // Apply sorting
    switch (selectedSortBy.value) {
      case 'Title':
        filtered.sort((a, b) => (a.title ?? '').compareTo(b.title ?? ''));
        break;
      case 'Status':
        filtered.sort((a, b) => (a.status ?? '').compareTo(b.status ?? ''));
        break;
      case 'Date':
      default:
        // Sort by noticeId (assuming higher ID = newer notice)
        filtered.sort((a, b) => (b.noticeId ?? 0).compareTo(a.noticeId ?? 0));
        break;
    }

    filteredNotices.assignAll(filtered);
    displayedNotices.assignAll(filtered);
  }

  /// Update statistics
  void _updateStatistics() {
    final total = allNotices.length;
    final approved = allNotices.where((n) => n.isApproved).length;
    final rejected = allNotices.where((n) => n.isRejected).length;
    final pending = allNotices.where((n) => n.isPending).length;

    statistics.value = {
      'total': total,
      'approved': approved,
      'rejected': rejected,
      'pending': pending,
    };
  }

  /// Delete notice
  Future<void> deleteNotice(NoticeModel notice) async {
    if (notice.noticeId == null) return;

    try {
      isDeletingNotice.value = true;

      final result = await _noticeService.deleteNotice(notice.noticeId!);

      if (result['success']) {
        // Remove from local lists
        allNotices.removeWhere((n) => n.noticeId == notice.noticeId);
        filteredNotices.removeWhere((n) => n.noticeId == notice.noticeId);
        displayedNotices.removeWhere((n) => n.noticeId == notice.noticeId);

        _updateStatistics();
        showSuccessMessage(message: result['message']);
      } else {
        showErrorMessage(message: result['message']);
      }
    } catch (e) {
      print('Error deleting notice: $e');
      showErrorMessage(message: 'Failed to delete notice');
    } finally {
      isDeletingNotice.value = false;
    }
  }

  /// Navigate to add notice
  Future<void> navigateToAddNotice() async {
    var result = await Get.toNamed(AppRoutes.addNotice);
    if (result == true) {
      _loadNotices();
    }
  }

  /// Navigate to edit notice
  void navigateToEditNotice(NoticeModel notice) {
    Get.toNamed('/add-notice', arguments: notice);
  }

  /// Get status color
  String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'green';
      case 'rejected':
        return 'red';
      case 'pending':
        return 'orange';
      default:
        return 'grey';
    }
  }

  /// Get status icon
  String getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'check_circle';
      case 'rejected':
        return 'cancel';
      case 'pending':
        return 'schedule';
      default:
        return 'help';
    }
  }
}
