import 'package:get/get.dart';
import '../../../../data_modal/student_fee_models.dart';
import '../services/fee_status_service.dart';

class FeeStatusController extends GetxController {
  final FeeStatusService _feeStatusService = FeeStatusService();

  // Observables
  final Rx<StudentFeeStatus?> feeStatus = Rx<StudentFeeStatus?>(null);
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt selectedStudentId = 1.obs;

  // Fee breakdown observables
  final RxMap<String, double> feeBreakdown = <String, double>{}.obs;
  final RxList<String> paidMonths = <String>[].obs;
  final RxList<String> pendingMonths = <String>[].obs;

  // Dashboard summary observables
  final RxMap<String, dynamic> feeSummary = <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadFeeStatus();
  }

  /// Load fee status for current student
  Future<void> loadFeeStatus({int? studentId}) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final response = await _feeStatusService.getStudentFeeStatus();

      if (response?.isSuccess == true && response?.data != null) {
        feeStatus.value = response!.data!;
        _updateFeeBreakdown();
        _updatePaymentHistory();
        await loadFeeSummary();
      } else {
        hasError.value = true;
        errorMessage.value = response?.message ?? 'Failed to load fee status';
        feeStatus.value = null;
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Error loading fee status: $e';
      feeStatus.value = null;
      print('Error in loadFeeStatus: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Load fee summary for dashboard
  Future<void> loadFeeSummary() async {
    try {
      final summary = await _feeStatusService.getFeeSummary();
      feeSummary.value = summary;
    } catch (e) {
      print('Error loading fee summary: $e');
      feeSummary.clear();
    }
  }

  /// Refresh fee status data
  Future<void> refreshFeeStatus() async {
    await loadFeeStatus(studentId: selectedStudentId.value);
  }

  /// Update fee breakdown
  void _updateFeeBreakdown() {
    if (feeStatus.value != null) {
      feeBreakdown.value = _feeStatusService.calculateFeeBreakdown(
        feeStatus.value!,
      );
    }
  }

  /// Update payment history
  void _updatePaymentHistory() {
    if (feeStatus.value != null) {
      paidMonths.value = _feeStatusService.getPaymentHistory(feeStatus.value!);
      pendingMonths.value = _feeStatusService.getPendingMonths(
        feeStatus.value!,
      );
    }
  }

  /// Set student ID and reload data
  void setStudentId(int studentId) {
    selectedStudentId.value = studentId;
    loadFeeStatus(studentId: studentId);
  }

  // Getters for UI
  bool get hasFeeData => feeStatus.value != null;

  bool get isPaidInFull => feeStatus.value?.isPaid ?? false;

  bool get hasPendingAmount => feeStatus.value?.hasPendingAmount ?? false;

  double get paymentProgress => feeStatus.value?.paymentProgress ?? 0.0;

  String get statusText => feeStatus.value?.status ?? 'Unknown';

  String get statusColor => feeStatus.value?.statusColor ?? '#757575';

  String get nextPaymentMonth => feeStatus.value?.nextPaymentMonth ?? 'None';

  // Fee amounts
  double get totalPayable => feeStatus.value?.totalPayable ?? 0.0;

  double get totalPaid => feeStatus.value?.totalPaid ?? 0.0;

  double get balanceDue => feeStatus.value?.balanceDue ?? 0.0;

  double get tuitionFee => feeStatus.value?.tuitionFee ?? 0.0;

  double get examFee => feeStatus.value?.examFee ?? 0.0;

  double get transportFee => feeStatus.value?.transportFee ?? 0.0;

  // Last payment info
  String get lastPaymentDate => feeStatus.value?.lastPaymentDate ?? 'N/A';

  String get lastPaymentMethod => feeStatus.value?.lastPaymentMethod ?? 'N/A';

  // Count information
  int get paidMonthsCount => paidMonths.length;

  int get pendingMonthsCount => pendingMonths.length;

  @override
  void onClose() {
    // Clean up if needed
    super.onClose();
  }
}
