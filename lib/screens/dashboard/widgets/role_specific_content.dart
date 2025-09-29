import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../../../data_modal/dashboard_models.dart';
import '../role_specific/student/student_dashboard_content.dart';
import '../role_specific/teacher/teacher_dashboard_content.dart';
import '../role_specific/admin/admin_dashboard_content.dart';
import '../role_specific/hr/hr_dashboard_content.dart';
import '../role_specific/class_teacher/class_teacher_dashboard_content.dart';

class RoleSpecificContent extends StatelessWidget {
  final String role;
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const RoleSpecificContent({
    super.key,
    required this.role,
    required this.stats,
    required this.notices,
    required this.events,
    required this.complaints,
  });

  @override
  Widget build(BuildContext context) {
    switch (role.toUpperCase()) {
      case 'STUDENT':
        return StudentDashboardContent(
          stats: stats,
          notices: notices,
          events: events,
          complaints: complaints,
        );
      case 'TEACHER':
        return TeacherDashboardContent(
          stats: stats,
          notices: notices,
          events: events,
          complaints: complaints,
        );
      case 'ADMIN':
        return AdminDashboardContent(
          stats: stats,
          notices: notices,
          events: events,
          complaints: complaints,
        );
      case 'ACCOUNT':
        return _buildAccountContent();
      case 'HR':
        return HRDashboardContent(
          stats: stats,
          notices: notices,
          events: events,
          complaints: complaints,
        );
      case 'CLASSTEACHER':
        return ClassTeacherDashboardContent(
          stats: stats,
          notices: notices,
          events: events,
        );
      case 'MANAGEMENT':
        return _buildManagementContent();
      case 'CLASSTEACHER':
        return _buildClassTeacherContent();
      default:
        return _buildDefaultContent();
    }
  }

  Widget _buildAccountContent() {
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
        children: [
          Icon(
            Icons.account_balance_rounded,
            color: AppColor.primaryColor,
            size: 48.w,
          ),
          Spacing.h(16),
          Text(
            'Account Management',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Financial management features coming soon',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildManagementContent() {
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
        children: [
          Icon(
            Icons.school_rounded,
            color: AppColor.primaryColor,
            size: 48.w,
          ),
          Spacing.h(16),
          Text(
            'Management Dashboard',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Manage classes, subjects, fees, and more',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildClassTeacherContent() {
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
        children: [
          Icon(Icons.school_rounded, color: AppColor.primaryColor, size: 48.w),
          Spacing.h(16),
          Text(
            'Class Teacher Dashboard',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Class management features coming soon',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultContent() {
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
        children: [
          Icon(
            Icons.dashboard_rounded,
            color: AppColor.primaryColor,
            size: 48.w,
          ),
          Spacing.h(16),
          Text(
            'Dashboard',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Welcome to your dashboard',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
