import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/notice_card.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/event_card.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/dashboard_header.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/role_specific_content.dart';
import 'management_dashboard_controller.dart';

class ManagementDashboardContent extends StatelessWidget {
  final ManagementDashboardController controller;

  const ManagementDashboardContent({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: controller.refreshDashboard,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            // Dashboard Header
            DashboardHeader(
              title: 'Master Dashboard',
              welcomeMessage: 'Welcome Back! Manager',
              currentDate: controller.getCurrentDate(),
              currentTime: controller.getCurrentTime(),
              onMenuTap: () {
                controller.scaffoldKey.currentState?.openDrawer();
              },
            ),

            // Main content
            Padding(
              padding: AppPaddings.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // System Overview
                  _buildSystemOverview(),

                  Spacing.h(24),

                  // Quick Actions
                  _buildQuickActions(),

                  Spacing.h(24),

                  // Latest Notices
                  _buildLatestNotices(),

                  Spacing.h(24),

                  // Upcoming Events
                  _buildUpcomingEvents(),

                  Spacing.h(100), // Extra space for bottom
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildLatestNotices() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Latest Notices',
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () => Get.toNamed(AppRoutes.noticeApproval),
              child: Text(
                'View All',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ],
        ),
        Spacing.h(20),
        Obx(() {
          if (controller.notices.isEmpty) {
            return _buildEmptyState('No notices available');
          }

          return Column(
            children: controller.notices.take(3).map((notice) {
              return NoticeCard(
                key: ValueKey('management_notice_${notice.noticeId}'),
                notice: notice,
                onTap: () => Get.toNamed(AppRoutes.noticeApproval),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  Widget _buildUpcomingEvents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Upcoming Events',
              style: MyTextTheme.largeBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextButton(
              onPressed: () => Get.toNamed(AppRoutes.events),
              child: Text(
                'View All',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.primaryColor,
                  fontSize: 14.sp,
                ),
              ),
            ),
          ],
        ),
        Spacing.h(20),
        Obx(() {
          if (controller.events.isEmpty) {
            return _buildEmptyState('No events available');
          }

          return Column(
            children: controller.events.take(3).map((event) {
              return EventCard(
                key: ValueKey('management_event_${event.eventId}'),
                event: event,
                onTap: () => Get.toNamed(AppRoutes.events),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  Widget _buildSystemOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'System Overview',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(20),
        Obx(() {
          final stats = controller.dashboardStats.value;
          if (stats == null) {
            return _buildLoadingStats();
          }

          // 2x2 Grid layout - always 2 cards per row
          return Column(
            children: [
              // First row - Total Students and Total Teachers
              Row(
                children: [
                  Expanded(
                    child: _buildStatsCard(
                      'Total Students',
                      '${stats.totalStudents ?? 0}',
                      Icons.people_rounded,
                      AppColor.primaryColor,
                      'Active students',
                      () => Get.toNamed(AppRoutes.studentRecord),
                    ),
                  ),
                  Spacing.w(16),
                  Expanded(
                    child: _buildStatsCard(
                      'Total Teachers',
                      '${stats.totalTeachers ?? 0}',
                      Icons.person_rounded,
                      AppColor.successColor,
                      'Active faculty',
                      () => Get.toNamed(AppRoutes.allTeachers),
                    ),
                  ),
                ],
              ),
              Spacing.h(16),
              // Second row - Total Classes and Total Vendors
              Row(
                children: [
                  Expanded(
                    child: _buildStatsCard(
                      'Total Classes',
                      '${stats.totalClasses ?? 0}',
                      Icons.class_rounded,
                      AppColor.infoColor,
                      'Active classes',
                      () => Get.toNamed(AppRoutes.classManagement),
                    ),
                  ),
                  Spacing.w(16),
                  Expanded(
                    child: _buildStatsCard(
                      'Total Vendors',
                      '${stats.totalVendors ?? 0}',
                      Icons.groups_2_rounded,
                      AppColor.warningColor,
                      'All employees',
                      () => Get.toNamed(AppRoutes.vendors),
                    ),
                  ),
                ],
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildLoadingStats() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildLoadingCard()),
            Spacing.w(12),
            Expanded(child: _buildLoadingCard()),
          ],
        ),
        Spacing.h(12),
        Row(
          children: [
            Expanded(child: _buildLoadingCard()),
            Spacing.w(12),
            Expanded(child: _buildLoadingCard()),
          ],
        ),
      ],
    );
  }

  Widget _buildLoadingCard() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: AppRadius.all(12),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildStatsCard(
    String title,
    String value,
    IconData icon,
    Color color,
    String subtitle,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon at top
            Container(
              padding: AppPaddings.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: AppRadius.all(12),
              ),
              child: Icon(icon, color: color, size: 24.w),
            ),

            Spacing.h(12),

            // Value - Large and prominent
            Text(
              value,
              style: MyTextTheme.veryLargeBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            Spacing.h(6),

            // Title - Responsive text
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textSecondary,
                fontSize: 13.sp,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            // Subtitle
            Spacing.h(2),
            Text(
              subtitle,
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textTertiary,
                fontSize: 11.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        Spacing.h(20),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 1.8, // Increased aspect ratio to make cards shorter
          ),
          itemCount: _getManagementActions().length,
          itemBuilder: (context, index) {
            final action = _getManagementActions()[index];
            return _buildActionCard(
              action['title'],
              action['icon'],
              action['color'],
              action['onTap'],
            );
          },
        ),
      ],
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
        padding: AppPaddings.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with background
            Container(
              padding: AppPaddings.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
              ),
              child: Icon(
                icon,
                color: color,
                size: 18.w,
              ),
            ),
            Spacing.h(6),
            // Title
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 11.sp,
                height: 1.0,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getManagementActions() {
    return [
      {
        'title': 'Manage Classes',
        'icon': Icons.class_,
        'color': Colors.blue,
        'onTap': () => Get.toNamed(AppRoutes.classManagement),
      },
      {
        'title': 'Manage Sections',
        'icon': Icons.layers,
        'color': Colors.green,
        'onTap': () => Get.toNamed(AppRoutes.sectionManagement),
      },
      {
        'title': 'Manage Period',
        'icon': Icons.schedule,
        'color': Colors.teal,
        'onTap': () => Get.toNamed(AppRoutes.periodTimeManagement),
      },
      {
        'title': 'Manage Subjects',
        'icon': Icons.book,
        'color': Colors.orange,
        'onTap': () => Get.toNamed(AppRoutes.subjectManagement),
      },
      {
        'title': 'Manage Streams',
        'icon': Icons.stream,
        'color': Colors.cyan,
        'onTap': () => Get.toNamed(AppRoutes.streamManagement),
      },
      {
        'title': 'Manage Fees',
        'icon': Icons.payment,
        'color': Colors.purple,
        'onTap': () => Get.toNamed(AppRoutes.feeManagement),
      },
      {
        'title': 'Transport',
        'icon': Icons.directions_bus,
        'color': Colors.teal,
        'onTap': () => Get.toNamed(AppRoutes.transportManagement),
      },
      {
        'title': 'Class Subjects',
        'icon': Icons.subject,
        'color': Colors.purple,
        'onTap': () => Get.toNamed(AppRoutes.classSubjectManagement),
      },
      {
        'title': 'Leave Management',
        'icon': Icons.event_busy,
        'color': Colors.orange,
        'onTap': () => Get.toNamed(AppRoutes.leaveManagement),
      },
      {
        'title': 'Exam Management',
        'icon': Icons.quiz,
        'color': Colors.purple,
        'onTap': () => Get.toNamed(AppRoutes.examManagement),
      },
      {
        'title': 'Time Table',
        'icon': Icons.schedule,
        'color': Colors.indigo,
        'onTap': () => Get.toNamed(AppRoutes.timeTableManagement),
      },
    ];
  }

  Widget _buildLoadingState() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: AppRadius.all(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: AppRadius.all(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Text(
        message,
        style: MyTextTheme.normal(14, Colors.grey[600]!),
        textAlign: TextAlign.center,
      ),
    );
  }

}
