import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';
import '../../../core/role/role_manager.dart';

class StudentDrawer extends StatelessWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onStudentProfileTap;
  final VoidCallback? onExamDateSheetTap;
  final VoidCallback? onTransportTap;
  final VoidCallback? onAttendanceTap;
  final VoidCallback? onTimeTableTap;
  final VoidCallback? onFeesTap;
  final VoidCallback? onHomeWorkTap;
  final VoidCallback? onStudentReportTap;
  final VoidCallback? onLogoutTap;

  const StudentDrawer({
    super.key,
    this.onDashboardTap,
    this.onStudentProfileTap,
    this.onExamDateSheetTap,
    this.onTransportTap,
    this.onAttendanceTap,
    this.onTimeTableTap,
    this.onFeesTap,
    this.onHomeWorkTap,
    this.onStudentReportTap,
    this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColor.surfaceColor,
        child: Column(
          children: [
            // Header with logo and branding
            _buildHeader(),

            // Navigation items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Dashboard
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: true,
                    onTap: onDashboardTap,
                  ),

                  // Student section with submenu
                  _buildStudentSection(),

                  // Logout
                  _buildLogoutItem(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor, AppColor.secondaryColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: AppPaddings.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo and branding
              Row(
                children: [
                  Container(
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: AppRadius.all(25),
                    ),
                    child: Padding(
                      padding: AppPaddings.all(8),
                      child: Image.asset(
                        Constant.logo,
                        width: 36.w,
                        height: 36.w,
                        color: AppColor.primaryColor,
                        colorBlendMode: BlendMode.srcIn,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.school_rounded,
                          color: AppColor.primaryColor,
                          size: 36.w,
                        ),
                      ),
                    ),
                  ),
                  Spacing.w(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EduPortal',
                          style: MyTextTheme.veryLargeBCB.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'School Management System',
                          style: MyTextTheme.mediumBCN.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Spacing.h(20),

              // User info
              Container(
                padding: AppPaddings.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person_rounded, color: Colors.white, size: 20.w),
                    Spacing.w(8),
                    Text(
                      RoleManager.getRoleDisplayName(UserRole.STUDENT),
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudentSection() {
    return Column(
      children: [
        // Student main item
        Container(
          margin: AppMargin.symmetric(h: 16, v: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.secondaryColor, AppColor.warningColor],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: AppRadius.all(12),
          ),
          child: ListTile(
            leading: Icon(
              Icons.school_rounded,
              color: Colors.white,
              size: 24.w,
            ),
            title: Text(
              'Student',
              style: MyTextTheme.mediumBCB.copyWith(color: Colors.white),
            ),
            trailing: Icon(
              Icons.keyboard_arrow_up_rounded,
              color: Colors.white,
              size: 24.w,
            ),
            onTap: () {
              // Toggle submenu if needed
            },
          ),
        ),

        // Student submenu items
        Container(
          margin: AppMargin.only(left: 32, right: 16),
          child: Column(
            children: [
              _buildSubMenuItem(
                icon: Icons.person_rounded,
                title: 'Student Profile',
                onTap: onStudentProfileTap,
              ),
              _buildSubMenuItem(
                icon: Icons.calendar_today_rounded,
                title: 'Exam Date Sheet',
                onTap: onExamDateSheetTap,
              ),
              _buildSubMenuItem(
                icon: Icons.directions_bus_rounded,
                title: 'Transport',
                onTap: onTransportTap,
              ),
              _buildSubMenuItem(
                icon: Icons.checklist_rounded,
                title: 'Attendance',
                onTap: onAttendanceTap,
              ),
              _buildSubMenuItem(
                icon: Icons.payment_rounded,
                title: 'Fees',
                onTap: onFeesTap,
              ),
              _buildSubMenuItem(
                icon: Icons.assignment_rounded,
                title: 'Home Work',
                onTap: onHomeWorkTap,
              ),
              _buildSubMenuItem(
                icon: Icons.analytics_rounded,
                title: 'Student Report',
                onTap: onStudentReportTap,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: AppMargin.symmetric(h: 16, v: 4),
      decoration: BoxDecoration(
        color: isSelected ? AppColor.primaryColor.withOpacity(0.1) : null,
        borderRadius: AppRadius.all(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? AppColor.primaryColor : AppColor.textSecondary,
          size: 24.w,
        ),
        title: Text(
          title,
          style: MyTextTheme.mediumBCN.copyWith(
            color: isSelected ? AppColor.primaryColor : AppColor.textPrimary,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSubMenuItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: AppMargin.only(bottom: 4),
      child: ListTile(
        leading: Container(
          width: 4.w,
          height: 4.w,
          decoration: BoxDecoration(
            color: AppColor.secondaryColor,
            borderRadius: AppRadius.all(2),
          ),
        ),
        title: Text(
          title,
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary),
        ),
        trailing: Icon(icon, color: AppColor.textSecondary, size: 20.w),
        onTap: onTap,
      ),
    );
  }

  Widget _buildLogoutItem() {
    return Container(
      margin: AppMargin.all(16),
      child: ListTile(
        leading: Icon(
          Icons.logout_rounded,
          color: AppColor.errorColor,
          size: 24.w,
        ),
        title: Text(
          'Logout',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.errorColor),
        ),
        onTap: onLogoutTap,
      ),
    );
  }
}
