import 'package:get/get.dart';
import '../../../core/base/baseController.dart';
import '../../../data_modal/dashboard_models.dart';
import '../../../apihelper/repositories/apirepository.dart';
import '../../../apihelper/api_provider/end_points.dart';

class AdminNoticeApprovalController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();

  final RxList<NoticeModel> notices = <NoticeModel>[].obs;
  final RxString filter = 'all'.obs; // Pending, Approved, Rejected, All
  final RxString search = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadNotices();
  }

  Future<void> loadNotices() async {
    setLoadingState(true);
    try {
      final response = await _api.getApi(EndPoints.getAllNotices);
      final List data = response.body?['data'] ?? [];
      notices.assignAll(data.map((e) => NoticeModel.fromJson(e)).toList());
    } catch (e) {
      print('Error loading notices: $e');
    } finally {
      setLoadingState(false);
    }
  }

  List<NoticeModel> get filteredNotices {
    final lower = search.value.toLowerCase();
    return notices.where((n) {
      final matchesText = lower.isEmpty ||
          (n.title ?? '').toLowerCase().contains(lower) ||
          (n.content ?? '').toLowerCase().contains(lower) ||
          (n.noticeId?.toString() ?? '').contains(lower);
      final status = (n.status ?? '').toLowerCase();
      final f = filter.value.toLowerCase();
      final matchesFilter = f == 'all' || status == f;
      return matchesText && matchesFilter;
    }).toList();
  }

  Future<void> updateStatus(int noticeId, String status) async {
    try {
      setLoadingState(true);
      await _api.putApiCall(
        EndPoints.updateNoticeStatus,
        {},
        query: {'noticeId': noticeId.toString(), 'status': status},
      );
      await loadNotices();
      Get.snackbar('Success', 'Notice ${status.toLowerCase()}');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update status');
    } finally {
      setLoadingState(false);
    }
  }
}


