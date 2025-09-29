import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import 'package:get/get.dart';
import '../../../../core/routes/app_routes.dart';

class AdminDashboardContent extends StatelessWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const AdminDashboardContent({
    super.key,
    required this.stats,
    required this.notices,
    required this.events,
    required this.complaints,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Admin overview stats
        _buildAdminStats(),

        Spacing.h(24),

        // Quick actions
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildAdminStats() {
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
        // 2x2 Grid layout - always 2 cards per row
        Column(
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
        ),
      ],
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
            childAspectRatio: 1.3, // Increased aspect ratio to prevent overflow
          ),
          itemCount: _getAdminActions().length,
          itemBuilder: (context, index) {
            final action = _getAdminActions()[index];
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
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.all(16),
          border: Border.all(color: color.withOpacity(0.2), width: 1),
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
            Container(
              padding: AppPaddings.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: AppRadius.all(12),
              ),
              child: Icon(icon, color: color, size: 24.w),
            ),
            Spacing.h(8),
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontSize: 13.sp,
                height: 1.2,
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

  List<Map<String, dynamic>> _getAdminActions() {
    return [
      {
        'title': 'Add New Student',
        'icon': Icons.person_add_alt_1_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentRegistration),
      },
      {
        'title': 'Add New Teacher',
        'icon': Icons.person_add_rounded,
        'color': AppColor.successColor,
        'onTap': () => Get.toNamed(AppRoutes.teacherRegistration),
      },
      {
        'title': 'Manage Classes',
        'icon': Icons.class_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.toNamed(AppRoutes.classManagement),
      },
      {
        'title': 'View Expenses',
        'icon': Icons.receipt_long_rounded,
        'color': AppColor.warningColor,
        'onTap': () => Get.toNamed(AppRoutes.expenses),
      },
    ];
  }
}
