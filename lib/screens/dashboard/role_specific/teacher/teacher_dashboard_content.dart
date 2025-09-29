import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../widgets/stats_card.dart';

class TeacherDashboardContent extends StatelessWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const TeacherDashboardContent({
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
        // Teacher-specific stats
        _buildTeacherStats(),

        // Spacing.h(24),

        // Class management
        // _buildClassManagement(),
        // Spacing.h(24),
      ],
    );
  }

  Widget _buildTeacherStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Teaching Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${events.length}',
                icon: Icons.event_rounded,
                color: AppColor.infoColor,
                subtitle: 'Upcoming',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Notices',
                value: '${notices.length}',
                icon: Icons.notifications_rounded,
                color: AppColor.warningColor,
                subtitle: 'Recent',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildClassManagement() {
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
                Icons.school_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Class Management',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Class stats
          Row(
            children: [
              _buildClassItem(
                'Total Classes',
                '${stats.totalClasses ?? 0}',
                AppColor.primaryColor,
                Icons.class_rounded,
              ),
              Spacing.w(16),
              _buildClassItem(
                'Students',
                '${stats.totalStudents ?? 0}',
                AppColor.successColor,
                Icons.people_rounded,
              ),
              Spacing.w(16),
              _buildClassItem(
                'Attendance',
                '${stats.attendancePercentage ?? 0}%',
                AppColor.infoColor,
                Icons.check_circle_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClassItem(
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
}
