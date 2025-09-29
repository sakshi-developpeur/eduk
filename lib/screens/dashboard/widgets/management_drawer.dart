import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';

class ManagementDrawer extends StatefulWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onLogoutTap;

  const ManagementDrawer({super.key, this.onDashboardTap, this.onLogoutTap});

  @override
  State<ManagementDrawer> createState() => _ManagementDrawerState();
}

class _ManagementDrawerState extends State<ManagementDrawer> {
  bool _isMasterExpanded = true;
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

                  // Master Section with expandable menu
                  _buildExpandableMasterSection(),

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
                      Icons.school_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    Spacing.w(8),
                    Text(
                      'Management',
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

  Widget _buildExpandableMasterSection() {
    return Column(
      children: [
        // Master Main Item
        GestureDetector(
          onTap: () {
            setState(() {
              _isMasterExpanded = !_isMasterExpanded;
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
                    Icons.school_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                Spacing.w(16),
                Expanded(
                  child: Text(
                    'Master Management',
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
                    _isMasterExpanded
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

        // Master Sub-items with smooth animation
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: _isMasterExpanded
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
                        icon: Icons.class_rounded,
                        title: 'Class',
                        subtitle: 'Manage classes',
                        isSelected: _selectedItem == 'Class',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Class';
                          });
                          Get.toNamed(AppRoutes.classManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.layers_rounded,
                        title: 'Section',
                        subtitle: 'Manage sections',
                        isSelected: _selectedItem == 'Section',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Section';
                          });
                          Get.toNamed(AppRoutes.sectionManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.schedule_rounded,
                        title: 'Period Time',
                        subtitle: 'Manage period times',
                        isSelected: _selectedItem == 'Period Time',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Period Time';
                          });
                          Get.toNamed(AppRoutes.periodTimeManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.book_rounded,
                        title: 'Subject',
                        subtitle: 'Manage subjects',
                        isSelected: _selectedItem == 'Subject',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Subject';
                          });
                          Get.toNamed(AppRoutes.subjectManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.stream_rounded,
                        title: 'Stream',
                        subtitle: 'Manage streams',
                        isSelected: _selectedItem == 'Stream',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Stream';
                          });
                          Get.toNamed(AppRoutes.streamManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.receipt_long_rounded,
                        title: 'Fee',
                        subtitle: 'Manage fee structures',
                        isSelected: _selectedItem == 'Fee',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Fee';
                          });
                          Get.toNamed(AppRoutes.feeManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.directions_bus_rounded,
                        title: 'Transport',
                        subtitle: 'Manage transport',
                        isSelected: _selectedItem == 'Transport',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Transport';
                          });
                          Get.toNamed(AppRoutes.transportManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.book_online_rounded,
                        title: 'Class Subject',
                        subtitle: 'Manage class subjects',
                        isSelected: _selectedItem == 'Class Subject',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Class Subject';
                          });
                          Get.toNamed(AppRoutes.classSubjectManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.event_busy_rounded,
                        title: 'Leave',
                        subtitle: 'Manage leaves',
                        isSelected: _selectedItem == 'Leave',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Leave';
                          });
                          Get.toNamed(AppRoutes.leaveManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.quiz_rounded,
                        title: 'Exam',
                        subtitle: 'Manage exams',
                        isSelected: _selectedItem == 'Exam',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Exam';
                          });
                          Get.toNamed(AppRoutes.examManagement);
                        },
                      ),
                      _buildDivider(),
                      _buildSubNavItem(
                        icon: Icons.calendar_today_rounded,
                        title: 'Time Table',
                        subtitle: 'Manage time tables',
                        isSelected: _selectedItem == 'Time Table',
                        onTap: () {
                          setState(() {
                            _selectedItem = 'Time Table';
                          });
                          Get.toNamed(AppRoutes.timeTableManagement);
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
