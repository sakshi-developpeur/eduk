import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';
import '../../../core/routes/app_routes.dart';

class AdminDrawer extends StatefulWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onLogoutTap;

  const AdminDrawer({super.key, this.onDashboardTap, this.onLogoutTap});

  @override
  State<AdminDrawer> createState() => _AdminDrawerState();
}

class _AdminDrawerState extends State<AdminDrawer> {
  bool _isAdminExpanded = true;
  bool _isMasterExpanded = false;
  bool _isHRExpanded = false;
  bool _isAccountsExpanded = false;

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
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: _selectedItem == 'Dashboard',
                    onTap: () {
                      setState(() => _selectedItem = 'Dashboard');
                      widget.onDashboardTap?.call();
                    },
                  ),

                  _buildExpandableSection(
                    isExpanded: _isAdminExpanded,
                    onToggle: () => setState(() => _isAdminExpanded = !_isAdminExpanded),
                    gradientColors: AppColor.primaryGradient,
                    icon: Icons.admin_panel_settings_rounded,
                    title: 'Admin',
                    children: [
                      _buildSubItem('Notice Approval', Icons.campaign_rounded, () {
                        Get.toNamed(AppRoutes.noticeApproval);
                      }),
                      _buildDivider(),
                      _buildSubItem('Teacher Feedback', Icons.feedback_rounded, () {
                        Get.toNamed(AppRoutes.teacherFeedbackAdmin);
                      }),
                      _buildDivider(),
                      _buildSubItem('CT Approval', Icons.verified_rounded, () {
                        Get.toNamed(AppRoutes.ctApproval);
                      }),
                      _buildDivider(),
                      _buildSubItem('Teacher Attendance', Icons.checklist_rounded, () {
                        Get.toNamed(AppRoutes.adminTeacherAttendance);
                      }),
                    ],
                  ),

                  _buildExpandableSection(
                    isExpanded: _isMasterExpanded,
                    onToggle: () => setState(() => _isMasterExpanded = !_isMasterExpanded),
                     gradientColors: AppColor.primaryGradient,
                    icon: Icons.menu_book_rounded,
                    title: 'Master',
                    children: [
                      _buildSubItem('Class', Icons.class_rounded, () => Get.toNamed(AppRoutes.classManagement)),
                      _buildDivider(),
                      _buildSubItem('Section', Icons.view_week_rounded, () => Get.toNamed(AppRoutes.sectionManagement)),
                      _buildDivider(),
                      _buildSubItem('Period Time', Icons.schedule_rounded, () => Get.toNamed(AppRoutes.periodTimeManagement)),
                      _buildDivider(),
                      _buildSubItem('Subject', Icons.menu_book_outlined, () => Get.toNamed(AppRoutes.subjectManagement)),
                      _buildDivider(),
                      _buildSubItem('Stream', Icons.stream_rounded, () => Get.toNamed(AppRoutes.streamManagement)),
                      _buildDivider(),
                      _buildSubItem('Fee', Icons.receipt_long_rounded, () => Get.toNamed(AppRoutes.feeManagement)),
                      _buildDivider(),
                      _buildSubItem('Transport', Icons.directions_bus_filled_rounded, () => Get.toNamed(AppRoutes.transportManagement)),
                      _buildDivider(),
                      _buildSubItem('Class Subject', Icons.subject_rounded, () => Get.toNamed(AppRoutes.classSubjectManagement)),
                      _buildDivider(),
                      _buildSubItem('Leave', Icons.event_busy_rounded, () => Get.toNamed(AppRoutes.leaveManagement)),
                      _buildDivider(),
                      _buildSubItem('Exam', Icons.quiz_rounded, () => Get.toNamed(AppRoutes.examManagement)),
                      _buildDivider(),
                      _buildSubItem('Add Time Table', Icons.table_chart_rounded, () => Get.toNamed(AppRoutes.timeTableManagement)),
                    ],
                  ),

                  _buildExpandableSection(
                    isExpanded: _isHRExpanded,
                    onToggle: () => setState(() => _isHRExpanded = !_isHRExpanded),
                     gradientColors: AppColor.primaryGradient,
                    icon: Icons.groups_rounded,
                    title: 'HR',
                    children: [
                      _buildSubItem('Add Teacher', Icons.person_add_rounded, () {
                        Get.toNamed(AppRoutes.teacherRegistration);
                      }),
                      _buildDivider(),
                      _buildSubItem('All Teachers', Icons.people_rounded, () {
                        Get.toNamed(AppRoutes.allTeachers);
                      }),
                      _buildDivider(),
                      _buildSubItem('Teacher Feedback', Icons.feedback_rounded, () {
                        Get.toNamed(AppRoutes.teacherFeedback);
                      }),
                      _buildDivider(),
                      _buildSubItem('Notice', Icons.campaign_rounded, () {
                        Get.toNamed(AppRoutes.notice);
                      }),
                      _buildDivider(),
                      _buildSubItem('Leave Manager', Icons.event_busy_rounded, () {
                        Get.toNamed(AppRoutes.leaveManager);
                      }),
                      _buildDivider(),
                      _buildSubItem('Events', Icons.event_rounded, () {
                        Get.toNamed(AppRoutes.events);
                      }),
                      _buildDivider(),
                      _buildSubItem('Vendors', Icons.business_rounded, () {
                        Get.toNamed(AppRoutes.vendors);
                      }),
                      _buildDivider(),
                      _buildSubItem('Teacher Attendance', Icons.checklist_rounded, () {
                        Get.toNamed(AppRoutes.markTeacherAttendance);
                      }),
                    ],
                  ),

                  _buildExpandableSection(
                    isExpanded: _isAccountsExpanded,
                    onToggle: () => setState(() => _isAccountsExpanded = !_isAccountsExpanded),
                    gradientColors: AppColor.primaryGradient,
                    icon: Icons.account_balance_wallet_rounded,
                    title: 'Accounts',
                    children: [
                      _buildSubItem('New Student', Icons.person_add_alt_1_rounded, () {
                        Get.toNamed(AppRoutes.studentRegistration);
                      }),
                      _buildDivider(),
                      _buildSubItem('Student Record', Icons.folder_rounded, () {
                        Get.toNamed(AppRoutes.studentRecord);
                      }),
                      _buildDivider(),
                      _buildSubItem('Expenses', Icons.receipt_rounded, () {
                        Get.toNamed(AppRoutes.expenses);
                      }),
                      _buildDivider(),
                      _buildSubItem('Teacher Salary', Icons.payments_rounded, () {
                        Get.toNamed(AppRoutes.teacherSalary);
                      }),
                    ],
                  ),

                  _buildLogoutItem(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _comingSoon() {
    Get.snackbar('Info', 'Coming soon');
  }

  Widget _buildHeader() {
    return Container(
      height: 200.h,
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
                          Icons.shield_rounded,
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
                        Text('VentureEduPro', style: MyTextTheme.veryLargeBCB.copyWith(color: Colors.white)),
                        Text('School Management System', style: MyTextTheme.mediumBCN.copyWith(color: Colors.white.withOpacity(0.9))),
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
                    Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 20.w),
                    Spacing.w(8),
                    Text('Admin', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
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
              color: isSelected ? AppColor.primaryColor.withOpacity(0.1) : Colors.transparent,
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
                Icon(icon, color: isSelected ? AppColor.primaryColor : AppColor.textSecondary, size: 20.w),
                Spacing.w(16),
                Expanded(
                  child: Text(
                    title,
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: isSelected ? AppColor.primaryColor : AppColor.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandableSection({
    required bool isExpanded,
    required VoidCallback onToggle,
    required List<Color> gradientColors,
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onToggle,
          child: Container(
            margin: AppMargin.symmetric(h: 16, v: 8),
            padding: AppPaddings.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradientColors, begin: Alignment.centerLeft, end: Alignment.centerRight),
              borderRadius: AppRadius.all(16),
              boxShadow: [
                BoxShadow(color: gradientColors.first.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 22.w),
                Spacing.w(16),
                Expanded(
                  child: Text(title, style: MyTextTheme.largeBCB.copyWith(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
                Icon(isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded, color: Colors.white, size: 20.w),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Container(
            margin: AppMargin.only(left: 8, right: 16, top: 8),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(12),
              border: Border.all(color: AppColor.borderColor.withOpacity(0.5), width: 1),
            ),
            child: Column(children: children),
          ),
          crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 250),
        ),
      ],
    );
  }

  Widget _buildSubItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColor.textSecondary, size: 20.w),
      title: Text(title, style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textPrimary)),
      onTap: onTap,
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
              border: Border.all(color: AppColor.errorColor.withOpacity(0.3), width: 1),
            ),
            child: Row(
              children: [
                Icon(Icons.logout_rounded, color: AppColor.errorColor, size: 20.w),
                Spacing.w(16),
                Expanded(
                  child: Text('Logout', style: MyTextTheme.mediumBCB.copyWith(color: AppColor.errorColor)),
                ),
                Icon(Icons.arrow_forward_rounded, color: AppColor.errorColor, size: 16.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


