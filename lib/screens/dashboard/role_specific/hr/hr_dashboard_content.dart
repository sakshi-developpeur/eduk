import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/screens/dashboard/dashboard_controller.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../widgets/stats_card.dart';

class HRDashboardContent extends BasePage<DashboardController> {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const HRDashboardContent({
    super.key,
    required this.stats,
    required this.notices,
    required this.events,
    required this.complaints,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HR-specific stats
          _buildHRStats(controller),

          Spacing.h(24),

          // Leave management section
          _buildLeaveManagement(controller),

          Spacing.h(24),

          // Recent activities
          _buildRecentActivities(controller),

          Spacing.h(24),
        ],
      );
    });
  }

  Widget _buildHRStats(DashboardController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'HR Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: Obx(
                () => StatsCard(
                  title: 'Total Staff',
                  value: '${controller.allTeachers.length}',
                  icon: Icons.people_rounded,
                  color: AppColor.primaryColor,
                  subtitle: 'Active employees',
                ),
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: Obx(
                () => StatsCard(
                  title: 'Notices',
                  value: '${controller.notices.length}',
                  icon: Icons.notifications_rounded,
                  color: AppColor.successColor,
                  subtitle: 'This month',
                ),
              ),
            ),
          ],
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: Obx(
                () => StatsCard(
                  title: 'Pending Leaves',
                  value: '${controller.pendingLeavesCount.value}',
                  icon: Icons.event_busy_rounded,
                  color: AppColor.warningColor,
                  subtitle: 'Awaiting approval',
                ),
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: Obx(
                () => StatsCard(
                  title: 'Total Leaves',
                  value: '${controller.leaves.length}',
                  icon: Icons.calendar_today_rounded,
                  color: AppColor.infoColor,
                  subtitle: 'All requests',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStaffItem(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.w),
          Spacing.h(8),
          Text(
            title,
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.h(4),
          Text(value, style: MyTextTheme.mediumBCB.copyWith(color: color)),
        ],
      ),
    );
  }

  Widget _buildQuickStaffAction(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: AppRadius.all(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16.w),
            Spacing.w(8),
            Text(title, style: MyTextTheme.smallBCB.copyWith(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaveManagement(DashboardController controller) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.event_busy_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Leave Management',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
              const Spacer(),
              Obx(
                () => controller.isLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.w,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColor.primaryColor,
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: controller.refreshLeaves,
                        child: Icon(
                          Icons.refresh_rounded,
                          color: AppColor.primaryColor,
                          size: 20.w,
                        ),
                      ),
              ),
            ],
          ),

          Spacing.h(16),

          Obx(() {
            if (controller.isLoading) {
              return Container(
                height: 100.h,
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColor.primaryColor,
                    ),
                  ),
                ),
              );
            } else if (controller.leaves.isEmpty) {
              return Container(
                height: 100.h,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.event_busy_rounded,
                        color: AppColor.textSecondary,
                        size: 32.w,
                      ),
                      Spacing.h(8),
                      Text(
                        'No leave requests found',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: AppColor.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Column(
                children: [
                  // Leave summary
                  Row(
                    children: [
                      _buildLeaveSummaryItem(
                        'Pending',
                        controller.pendingLeavesCount.value,
                        AppColor.warningColor,
                      ),
                      Spacing.w(16),
                      _buildLeaveSummaryItem(
                        'Approved',
                        controller.approvedLeavesCount.value,
                        AppColor.successColor,
                      ),
                      Spacing.w(16),
                      _buildLeaveSummaryItem(
                        'Rejected',
                        controller.rejectedLeavesCount.value,
                        AppColor.errorColor,
                      ),
                    ],
                  ),

                  Spacing.h(16),

                  // Recent leave requests
                  Text(
                    'Recent Leave Requests',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.textPrimary,
                    ),
                  ),
                  Spacing.h(12),

                  // Leave list
                  ...controller.leaves
                      .take(3)
                      .map((leave) => _buildLeaveItem(leave))
                      .toList(),

                  if (controller.leaves.value.length > 3)
                    Padding(
                      padding: AppPaddings.only(top: 8),
                      child: GestureDetector(
                        onTap: () {
                          Get.toNamed(AppRoutes.leaveManager);
                        },
                        child: Text(
                          'View all ${controller.leaves.value.length} requests',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.primaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            }
          }),
        ],
      ),
    );
  }

  Widget _buildLeaveSummaryItem(String title, int count, Color color) {
    return Expanded(
      child: Container(
        padding: AppPaddings.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: AppRadius.all(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(
              count.toString(),
              style: MyTextTheme.largeBCB.copyWith(color: color),
            ),
            Spacing.h(4),
            Text(
              title,
              style: MyTextTheme.smallBCN.copyWith(color: color),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaveItem(LeaveModel leave) {
    Color statusColor = _getLeaveStatusColor(leave.status);
    IconData statusIcon = _getLeaveStatusIcon(leave.status);

    return Container(
      margin: AppMargin.only(bottom: 8),
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(8),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Container(
            padding: AppPaddings.all(8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: AppRadius.all(6),
            ),
            child: Icon(statusIcon, color: statusColor, size: 16.w),
          ),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  leave.teacherName ?? 'Unknown Teacher',
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(2),
                Text(
                  '${leave.leaveType} • ${leave.noOfDays} day(s)',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                Spacing.h(2),
                Text(
                  '${leave.fromDate} to ${leave.toDate}',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: AppPaddings.symmetric(h: 8, v: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: AppRadius.all(4),
            ),
            child: Text(
              leave.status ?? 'Unknown',
              style: MyTextTheme.smallBCB.copyWith(color: statusColor),
            ),
          ),
        ],
      ),
    );
  }

  Color _getLeaveStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return AppColor.successColor;
      case 'pending':
        return AppColor.warningColor;
      case 'rejected':
        return AppColor.errorColor;
      default:
        return AppColor.textSecondary;
    }
  }

  IconData _getLeaveStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.schedule_rounded;
      case 'rejected':
        return Icons.cancel_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  Widget _buildRecentActivities(DashboardController controller) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.timeline_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Recent Activities',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Activity items
          if (notices.isNotEmpty)
            _buildActivityItem(
              'Notice Published',
              notices.first.title ?? 'New notice available',
              Icons.notifications_rounded,
              AppColor.infoColor,
              'Recently',
            ),
          if (events.isNotEmpty)
            _buildActivityItem(
              'Event Scheduled',
              events.first.title ?? 'New event scheduled',
              Icons.event_rounded,
              AppColor.successColor,
              'Recently',
            ),
          Obx(() {
            if (controller.leaves.isNotEmpty) {
              final firstLeave = controller.leaves.first;
              return _buildActivityItem(
                'Leave Request',
                '${firstLeave.teacherName} applied for ${firstLeave.leaveType}',
                Icons.event_busy_rounded,
                AppColor.warningColor,
                'Recently',
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    String title,
    String description,
    IconData icon,
    Color color,
    String time,
  ) {
    return Padding(
      padding: AppPaddings.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: AppPaddings.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: AppRadius.all(8),
            ),
            child: Icon(icon, color: color, size: 16.w),
          ),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(2),
                Text(
                  description,
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(
            time,
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32.w),
            Spacing.h(8),
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getHRActions() {
    return [
      {
        'title': 'Add Staff',
        'icon': Icons.person_add_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.snackbar('Info', 'Add Staff feature coming soon'),
      },
      {
        'title': 'Staff List',
        'icon': Icons.people_rounded,
        'color': AppColor.successColor,
        'onTap': () => Get.snackbar('Info', 'Staff List feature coming soon'),
      },
      {
        'title': 'Leave Management',
        'icon': Icons.event_busy_rounded,
        'color': AppColor.warningColor,
        'onTap': () =>
            Get.snackbar('Info', 'Leave Management feature coming soon'),
      },
      {
        'title': 'Payroll',
        'icon': Icons.payments_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.snackbar('Info', 'Payroll feature coming soon'),
      },
      {
        'title': 'Recruitment',
        'icon': Icons.work_rounded,
        'color': AppColor.secondaryColor,
        'onTap': () => Get.snackbar('Info', 'Recruitment feature coming soon'),
      },
      {
        'title': 'Notice Board',
        'icon': Icons.notifications_rounded,
        'color': AppColor.errorColor,
        'onTap': () => Get.snackbar('Info', 'Notice Board feature coming soon'),
      },
      {
        'title': 'Feedback',
        'icon': Icons.feedback_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.snackbar('Info', 'Feedback feature coming soon'),
      },
      {
        'title': 'Events',
        'icon': Icons.event_rounded,
        'color': AppColor.successColor,
        'onTap': () => Get.snackbar('Info', 'Events feature coming soon'),
      },
    ];
  }
}
