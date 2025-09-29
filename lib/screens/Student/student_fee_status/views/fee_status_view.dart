import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/myButton.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/my_appbar.dart';
import '../../../../app_manager/loading_widget.dart';
import '../controllers/fee_status_controller.dart';
import '../widgets/fee_status_header.dart';
import '../widgets/fee_breakdown_card.dart';
import '../widgets/payment_progress_card.dart';
import '../widgets/payment_history_card.dart';

class FeeStatusView extends StatelessWidget {
  const FeeStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FeeStatusController>();

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Fee Status',
        backgroundColor: AppColor.primaryColor,
        action: [
          IconButton(
            onPressed: () => controller.refreshFeeStatus(),
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: LoadingWidget());
        }

        if (controller.hasError.value) {
          return _buildErrorState(controller);
        }

        if (!controller.hasFeeData) {
          return _buildEmptyState();
        }

        return _buildFeeContent(controller);
      }),
    );
  }

  Widget _buildFeeContent(FeeStatusController controller) {
    return RefreshIndicator(
      onRefresh: () => controller.refreshFeeStatus(),
      color: AppColor.primaryColor,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: AppPaddings.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fee Status Header
            FeeStatusHeader(
              studentName:
                  "Student Name :  ${UserData().getProfileData.firstName} ${UserData().getProfileData.lastName}",
              studentClass:
                  "Class : ${UserData().getProfileData.className}" +
                  '', // You can get this from user data
              status: controller.statusText,
              statusColor: Color(
                int.parse(controller.statusColor.replaceFirst('#', '0xFF')),
              ),
            ),

            Spacing.h(20),

            // Payment Progress
            PaymentProgressCard(
              paymentProgress: controller.paymentProgress,
              totalPaid: controller.totalPaid,
              totalPayable: controller.totalPayable,
              status: controller.statusText,
            ),

            Spacing.h(20),

            // Fee Breakdown
            FeeBreakdownCard(
              feeBreakdown: controller.feeBreakdown,
              totalPayable: controller.totalPayable,
              totalPaid: controller.totalPaid,
              balanceDue: controller.balanceDue,
            ),

            Spacing.h(20),

            // Payment History
            PaymentHistoryCard(
              paidMonths: controller.paidMonths,
              pendingMonths: controller.pendingMonths,
              lastPaymentDate: controller.lastPaymentDate,
              lastPaymentMethod: controller.lastPaymentMethod,
            ),

            Spacing.h(20), 
          ],
        ),
      ),
    );
  }

  

  Widget _buildErrorState(FeeStatusController controller) {
    return Center(
      child: Padding(
        padding: AppPaddings.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColor.errorColor,
              size: 64.w,
            ),
            Spacing.h(16),
            Text(
              'Error Loading Fee Status',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),
            Spacing.h(8),
            Text(
              controller.errorMessage.value,
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            Spacing.h(20),
            MyButton(
              title: 'Retry',
              onPress: () => controller.refreshFeeStatus(),
              color: AppColor.primaryColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: AppPaddings.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_rounded,
              color: AppColor.textSecondary,
              size: 64.w,
            ),
            Spacing.h(16),
            Text(
              'No Fee Information Available',
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),
            Spacing.h(8),
            Text(
              'Fee status information is not available at the moment.',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showPaymentDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Payment Options'),
        content: const Text(
          'Choose your preferred payment method to proceed with fee payment.',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              // Navigate to actual payment screen
              Get.snackbar(
                'Payment',
                'Redirecting to payment gateway...',
                backgroundColor: AppColor.primaryColor,
                colorText: Colors.white,
              );
            },
            child: const Text('Proceed'),
          ),
        ],
      ),
    );
  }

  void _showReceiptDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Download Receipt'),
        content: const Text('Select the receipt you want to download.'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              Get.snackbar(
                'Receipt',
                'Receipt download started...',
                backgroundColor: AppColor.successColor,
                colorText: Colors.white,
              );
            },
            child: const Text('Download'),
          ),
        ],
      ),
    );
  }
}
