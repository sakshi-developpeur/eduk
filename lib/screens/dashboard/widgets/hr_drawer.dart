import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';

class HRDrawer extends StatefulWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onLogoutTap;

  const HRDrawer({super.key, this.onDashboardTap, this.onLogoutTap});

  @override
  State<HRDrawer> createState() => _HRDrawerState();
}

class _HRDrawerState extends State<HRDrawer> {
  bool _isHRExpanded = true;
  String _selectedItem = 'Dashboard';

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Dashboard
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: _selectedItem == 'Dashboard',
                    onTap: () {
                      setState(() {
                        _selectedItem = 'Dashboard';
                      });
                      widget.onDashboardTap?.call();
                    },
                  ),

                  // HR Section with expandable menu
                  _buildExpandableHRSection(),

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
      height: 190.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColor.primaryGradient,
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
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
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
              Container(
                padding: AppPaddings.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.people_alt_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    Spacing.w(8),
                    Text(
                      'HR Management',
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

  Widget _buildExpandableHRSection() {
    return Column(
      children: [
        // HR Main Item
        GestureDetector(
          onTap: () {
            setState(() {
              _isHRExpanded = !_isHRExpanded;
            });
          },
          child: Container(
            margin: AppMargin.symmetric(h: 16, v: 8),
            padding: AppPaddings.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColor.primaryColor, AppColor.secondaryColor],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: AppRadius.all(16),
              boxShadow: [
                BoxShadow(
                  color: AppColor.primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Icon(
                    Icons.people_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Text(
                    'HR Management',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: AppPaddings.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(6),
                  ),
                  child: Icon(
                    _isHRExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),

        // HR Sub-items with smooth animation
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: _isHRExpanded
              ? Container(
                  margin: AppMargin.only(left: 8, right: 16, top: 8),
                  decoration: BoxDecoration(
                    color: AppColor.backgroundColor,
                    borderRadius: AppRadius.all(12),
                    border: Border.all(
                      color: AppColor.borderColor.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      _buildSubNavItem(
                        icon: Icons.person_add_rounded,
                        title: 'Add Teacher',
                        subtitle: 'Register new teacher',
                        isSelected: _selectedItem == 'Add Teacher',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Add Teacher';
                          });
                          Get.toNamed('/teacher-registration');
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.people_rounded,
                        title: 'All Teachers',
                        subtitle: 'View all teachers',
                        isSelected: _selectedItem == 'All Teachers',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'All Teachers';
                          });
                          Get.toNamed('/all-teachers');
                        },
                      ),
                      _buildSubNavItem(
                        icon: Icons.feedback_rounded,
                        title: 'Teacher Feedback',
                        subtitle: 'Submit teacher feedback',
                        isSelected: _selectedItem == 'Teacher Feedback',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Teacher Feedback';
                          });
                          Get.toNamed('/teacher-feedback');
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.campaign_rounded,
                        title: 'Notice',
                        subtitle: 'Manage notices',
                        isSelected: _selectedItem == 'Notice',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Notice';
                          });
                          Get.toNamed(AppRoutes.notice);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.event_busy_rounded,
                        title: 'Leave Manager',
                        subtitle: 'Manage leave requests',
                        isSelected: _selectedItem == 'Leave Manager',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Leave Manager';
                          });
                          Get.toNamed('/leave-manager');
                        },
                      ),

                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.business_rounded,
                        title: 'Vendors',
                        subtitle: 'Manage vendors',
                        isSelected: _selectedItem == 'Vendors',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Vendors';
                          });
                          Get.toNamed(AppRoutes.vendors);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.checklist_rounded,
                        title: 'Teacher Attendance',
                        subtitle: 'Track teacher attendance',
                        isSelected: _selectedItem == 'Teacher Attendance',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Teacher Attendance';
                          });
                          Get.toNamed(AppRoutes.markTeacherAttendance);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.event_rounded,
                        title: 'Events',
                        subtitle: 'Manage school events',
                        isSelected: _selectedItem == 'Events',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Events';
                          });
                          Get.toNamed(AppRoutes.events);
                        },
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: AppMargin.symmetric(h: 16, v: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.all(12),
          child: Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColor.primaryColor.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: AppRadius.all(12),
              border: isSelected
                  ? Border.all(
                      color: AppColor.primaryColor.withOpacity(0.3),
                      width: 1,
                    )
                  : null,
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColor.primaryColor.withOpacity(0.15)
                        : AppColor.backgroundColor,
                    borderRadius: AppRadius.all(8),
                    border: Border.all(
                      color: isSelected
                          ? AppColor.primaryColor.withOpacity(0.3)
                          : AppColor.borderColor.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected
                        ? AppColor.primaryColor
                        : AppColor.textSecondary,
                    size: 20,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Text(
                    title,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: isSelected
                          ? AppColor.primaryColor
                          : AppColor.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    padding: AppPaddings.all(4),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: AppRadius.all(4),
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubNavItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: AppMargin.only(left: 8, right: 8, top: 4, bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.all(12),
          child: Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColor.primaryColor.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: AppRadius.all(12),
              border: isSelected
                  ? Border.all(
                      color: AppColor.primaryColor.withOpacity(0.3),
                      width: 1.5,
                    )
                  : null,
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColor.primaryColor.withOpacity(0.15)
                        : AppColor.backgroundColor,
                    borderRadius: AppRadius.all(8),
                    border: Border.all(
                      color: isSelected
                          ? AppColor.primaryColor.withOpacity(0.3)
                          : AppColor.borderColor.withOpacity(0.5),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: isSelected
                        ? AppColor.primaryColor
                        : AppColor.textSecondary,
                    size: 18,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: isSelected
                              ? AppColor.primaryColor
                              : AppColor.textPrimary,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                      Spacing.h(2),
                      Text(
                        subtitle,
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Container(
                    padding: AppPaddings.all(4),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: AppRadius.all(4),
                    ),
                    child: Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      margin: AppMargin.symmetric(h: 16),
      height: 1,
      color: AppColor.borderColor.withOpacity(0.3),
    );
  }

  Widget _buildLogoutItem() {
    return Container(
      margin: AppMargin.all(16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onLogoutTap,
          borderRadius: AppRadius.all(12),
          child: Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: AppColor.errorColor.withOpacity(0.1),
              borderRadius: AppRadius.all(12),
              border: Border.all(
                color: AppColor.errorColor.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: AppColor.errorColor.withOpacity(0.15),
                    borderRadius: AppRadius.all(8),
                    border: Border.all(
                      color: AppColor.errorColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.logout_rounded,
                    color: AppColor.errorColor,
                    size: 20,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Text(
                    'Logout',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.errorColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: AppPaddings.all(4),
                  decoration: BoxDecoration(
                    color: AppColor.errorColor,
                    borderRadius: AppRadius.all(4),
                  ),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
