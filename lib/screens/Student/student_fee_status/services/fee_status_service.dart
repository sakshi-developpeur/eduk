import 'package:get/get.dart';
import '../../../../apihelper/api_provider/end_points.dart';
import '../../../../apihelper/repositories/apirepository.dart';
import '../../../../data_modal/student_fee_models.dart';
import '../../../../app_manager/user_data.dart';

class FeeStatusService {
  final ApiRepository _apiRepository = Get.find<ApiRepository>();

  /// Get student fee status by student ID
  Future<FeeStatusResponse?> getStudentFeeStatus() async {
    try {
      // Use provided studentId or get from user data
      final id = UserData().getProfileData.studentId ?? 1;

      final response = await _apiRepository.getApi(
        EndPoints.getStudentFeeStatus,
        query: {'studentId': id.toString()},
      );

      if (response.statusCode == 200 && response.body != null) {
        return FeeStatusResponse.fromJson(response.body);
      }
      return null;
    } catch (e) {
      print('Error getting student fee status: $e');
      return null;
    }
  }

  /// Get fee summary for dashboard (optimized for dashboard use)
  Future<Map<String, dynamic>> getFeeSummary() async {
    try {
      final feeResponse = await getStudentFeeStatus();

      if (feeResponse?.isSuccess == true && feeResponse?.data != null) {
        final feeData = feeResponse!.data!;

        return {
          'totalFees': feeData.totalPayable.toInt(),
          'paidFees': feeData.totalPaid.toInt(),
          'pendingFees': feeData.balanceDue.toInt(),
          'paymentProgress': (feeData.paymentProgress * 100).toInt(),
          'status': feeData.status,
          'paidMonthsCount': feeData.paidMonthsCount,
          'lastPaymentDate': feeData.lastPaymentDate,
          'lastPaymentMethod': feeData.lastPaymentMethod,
        };
      }

      return {
        'totalFees': 0,
        'paidFees': 0,
        'pendingFees': 0,
        'paymentProgress': 0,
        'status': 'Unknown',
        'paidMonthsCount': 0,
        'lastPaymentDate': null,
        'lastPaymentMethod': null,
      };
    } catch (e) {
      print('Error getting fee summary: $e');
      return {
        'totalFees': 0,
        'paidFees': 0,
        'pendingFees': 0,
        'paymentProgress': 0,
        'status': 'Error',
        'paidMonthsCount': 0,
        'lastPaymentDate': null,
        'lastPaymentMethod': null,
      };
    }
  }

  /// Calculate total fees breakdown
  Map<String, double> calculateFeeBreakdown(StudentFeeStatus feeStatus) {
    return {
      'Tuition Fee': feeStatus.tuitionFee,
      'Exam Fee': feeStatus.examFee,
      'Transport Fee': feeStatus.transportFee,
      'Total Payable': feeStatus.totalPayable,
      'Total Paid': feeStatus.totalPaid,
      'Balance Due': feeStatus.balanceDue,
    };
  }

  /// Get payment history (paid months)
  List<String> getPaymentHistory(StudentFeeStatus feeStatus) {
    return feeStatus.paidMonths;
  }

  /// Get pending months
  List<String> getPendingMonths(StudentFeeStatus feeStatus) {
    const allMonths = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return allMonths
        .where((month) => !feeStatus.paidMonths.contains(month))
        .toList();
  }
}
