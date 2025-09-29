import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/leave_manager_controller.dart';

class LeaveManagerHeader extends StatelessWidget {
  final LeaveManagerController controller;

  const LeaveManagerHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.all(16),
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and refresh button
          Row(
            children: [
              Icon(
                Icons.event_busy_rounded,
                color: AppColor.surfaceColor,
                size: 28.w,
              ),
              Spacing.w(12),
              Expanded(
                child: Text(
                  'Leave Management System',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.surfaceColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Obx(
                () => controller.isLoadingLeaves.value
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColor.surfaceColor,
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: controller.refreshLeaves,
                        child: Icon(
                          Icons.refresh_rounded,
                          color: AppColor.surfaceColor,
                          size: 24.w,
                        ),
                      ),
              ),
            ],
          ),

          Spacing.h(20),

          // Statistics cards
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Leaves',
                    '${controller.statistics['total'] ?? 0}',
                    Icons.calendar_today_rounded,
                    AppColor.surfaceColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Pending',
                    '${controller.statistics['pending'] ?? 0}',
                    Icons.schedule_rounded,
                    AppColor.warningColor,
                  ),
                ),
              ],
            ),
          ),

          Spacing.h(12),

          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Approved',
                    '${controller.statistics['approved'] ?? 0}',
                    Icons.check_circle_rounded,
                    AppColor.successColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Rejected',
                    '${controller.statistics['rejected'] ?? 0}',
                    Icons.cancel_rounded,
                    AppColor.errorColor,
                  ),
                ),
              ],
            ),
          ),

          Spacing.h(16),

          // Approval rate
          Obx(
            () => Container(
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: AppColor.surfaceColor.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
                border: Border.all(
                  color: AppColor.surfaceColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    color: AppColor.surfaceColor,
                    size: 20.w,
                  ),
                  Spacing.w(8),
                  Text(
                    'Approval Rate: ${controller.statistics['approvalRate'] ?? 0}%',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(
          color: AppColor.surfaceColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24.w),
          Spacing.h(8),
          Text(
            value,
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.surfaceColor,
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
            ),
          ),
          Spacing.h(4),
          Text(
            title,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.surfaceColor.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
