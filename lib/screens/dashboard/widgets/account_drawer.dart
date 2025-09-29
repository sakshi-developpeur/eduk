import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';
import '../../../core/role/role_manager.dart';

class AccountDrawer extends StatelessWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onNewStudentTap;
  final VoidCallback? onStudentDocumentsTap;
  final VoidCallback? onTeacherSalaryTap;
  final VoidCallback? onStudentRecordTap;
  final VoidCallback? onExpensesTap;
  final VoidCallback? onLogoutTap;

  const AccountDrawer({
    super.key,
    this.onDashboardTap,
    this.onNewStudentTap,
    this.onStudentDocumentsTap,
    this.onTeacherSalaryTap,
    this.onStudentRecordTap,
    this.onExpensesTap,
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

                  // Accounts section with submenu
                  _buildAccountsSection(),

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
                    Icon(
                      Icons.account_balance_wallet_rounded,
                      color: Colors.white,
                      size: 20.w,
                    ),
                    Spacing.w(8),
                    Text(
                      RoleManager.getRoleDisplayName(UserRole.ACCOUNT),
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

  Widget _buildAccountsSection() {
    return Column(
      children: [
        // Accounts main item
        Container(
          margin: AppMargin.symmetric(h: 16, v: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.pink],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: AppRadius.all(12),
          ),
          child: ListTile(
            leading: Icon(
              Icons.account_balance_wallet_rounded,
              color: Colors.white,
              size: 24.w,
            ),
            title: Text(
              'Accounts',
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

        // Accounts submenu items
        Container(
          margin: AppMargin.only(left: 32, right: 16),
          child: Column(
            children: [
              _buildSubMenuItem(
                icon: Icons.person_add_rounded,
                title: 'New Student',
                isSelected: true, // This is highlighted in the image
                onTap: onNewStudentTap,
              ),

              _buildSubMenuItem(
                icon: Icons.payments_rounded,
                title: 'Teacher Salary',
                onTap: onTeacherSalaryTap,
              ),
              _buildSubMenuItem(
                icon: Icons.folder_rounded,
                title: 'Student Record',
                onTap: onStudentRecordTap,
              ),
              _buildSubMenuItem(
                icon: Icons.receipt_rounded,
                title: 'Expenses',
                onTap: onExpensesTap,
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
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: AppMargin.only(bottom: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.orange.withOpacity(0.1) : null,
        borderRadius: AppRadius.all(8),
      ),
      child: ListTile(
        leading: Container(
          width: 4.w,
          height: 4.w,
          decoration: BoxDecoration(
            color: isSelected ? Colors.orange : AppColor.textSecondary,
            borderRadius: AppRadius.all(2),
          ),
        ),
        title: Text(
          title,
          style: MyTextTheme.mediumBCN.copyWith(
            color: isSelected ? Colors.orange : AppColor.textPrimary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        trailing: Icon(
          icon,
          color: isSelected ? Colors.orange : AppColor.textSecondary,
          size: 20.w,
        ),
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
