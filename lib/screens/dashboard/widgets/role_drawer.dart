import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../core/role/role_manager.dart';
import 'student_drawer.dart';
import 'account_drawer.dart';
import 'hr_drawer.dart';
import 'admin_drawer.dart';
import 'management_drawer.dart';

class RoleDrawer extends StatelessWidget {
  final VoidCallback? onDashboardTap;
  final VoidCallback? onLogoutTap;

  const RoleDrawer({super.key, this.onDashboardTap, this.onLogoutTap});

  @override
  Widget build(BuildContext context) {
    final userRole = RoleManager.getCurrentRole();

    switch (userRole) {
      case UserRole.STUDENT:
        return StudentDrawer(
          onDashboardTap: onDashboardTap,
          onStudentProfileTap: () => Get.toNamed('/student-profile'),
          onExamDateSheetTap: () => Get.toNamed('/student-exam-datesheet'),
          onTransportTap: () => Get.toNamed('/student-transport'),
          onAttendanceTap: () => Get.toNamed('/student-attendance'),
          onTimeTableTap: () => Get.toNamed('/student-timetable'),
          onFeesTap: () {
            Get.toNamed(AppRoutes.studentFeeStatus);
          },
          onHomeWorkTap: () => Get.toNamed('/student-homework'),
          onStudentReportTap: () => Get.toNamed('/student-exam-result'),
          onLogoutTap: onLogoutTap,
        );

      case UserRole.ACCOUNT:
        return AccountDrawer(
          onDashboardTap: onDashboardTap,
          onNewStudentTap: () {
            Get.back();
            Get.toNamed(AppRoutes.studentRegistration);
          },

          onTeacherSalaryTap: () {
            Get.back();
            Get.toNamed(AppRoutes.teacherSalary);
          },
          onStudentRecordTap: () {
            Get.back();
            Get.toNamed(AppRoutes.studentRecord);
          },
          onExpensesTap: () {
            Get.back();
            Get.toNamed(AppRoutes.expenses);
          },
          onLogoutTap: onLogoutTap,
        );

      case UserRole.TEACHER:
        return _buildTeacherDrawer();

      case UserRole.ADMIN:
        return AdminDrawer(
          onDashboardTap: onDashboardTap,
          onLogoutTap: onLogoutTap,
        );

      case UserRole.HR:
        return HRDrawer(
          onDashboardTap: onDashboardTap,
          onLogoutTap: onLogoutTap,
        );

      case UserRole.CLASSTEACHER:
        return _buildClassTeacherDrawer();

      case UserRole.MANAGEMENT:
        return const ManagementDrawer();

      default:
        return StudentDrawer(
          onDashboardTap: onDashboardTap,
          onLogoutTap: onLogoutTap,
        );
    }
  }

  Widget _buildTeacherDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            _buildHeader('Teacher'),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: true,
                    onTap: onDashboardTap,
                  ),
                  _buildNavItem(
                    icon: Icons.account_box_rounded,
                    title: 'Teacher Profile',
                    onTap: () => Get.toNamed(AppRoutes.teacherProfile),
                  ),

                  _buildNavItem(
                    icon: Icons.assignment_rounded,
                    title: 'Assignment',
                    onTap: () => Get.toNamed(AppRoutes.assignments),
                  ),

                  _buildNavItem(
                    icon: Icons.school_rounded,
                    title: 'Teacher Leave',
                    onTap: () => Get.toNamed(AppRoutes.teacherLeave),
                  ),
                  _buildNavItem(
                    icon: Icons.report_rounded,
                    title: 'All Complaint',
                    onTap: () => Get.toNamed(AppRoutes.studentComplain),
                  ),
                  _buildNavItem(
                    icon: Icons.schedule_rounded,
                    title: 'My Time Table',
                    onTap: () => Get.toNamed(AppRoutes.teacherTimeTable),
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

  Widget _buildAdminDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            _buildHeader('Admin'),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: true,
                    onTap: onDashboardTap,
                  ),
                  _buildNavItem(
                    icon: Icons.school_rounded,
                    title: 'School Management',
                    onTap: () => Get.snackbar(
                      'Info',
                      'School Management feature coming soon',
                    ),
                  ),
                  _buildNavItem(
                    icon: Icons.people_rounded,
                    title: 'User Management',
                    onTap: () => Get.snackbar(
                      'Info',
                      'User Management feature coming soon',
                    ),
                  ),
                  _buildNavItem(
                    icon: Icons.settings_rounded,
                    title: 'Settings',
                    onTap: () =>
                        Get.snackbar('Info', 'Settings feature coming soon'),
                  ),
                  _buildNavItem(
                    icon: Icons.analytics_rounded,
                    title: 'Reports',
                    onTap: () =>
                        Get.snackbar('Info', 'Reports feature coming soon'),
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

  Widget _buildClassTeacherDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            _buildHeader('Class Teacher'),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildNavItem(
                    icon: Icons.dashboard_rounded,
                    title: 'Dashboard',
                    isSelected: true,
                    onTap: onDashboardTap,
                  ),
                  _buildNavItem(
                    icon: Icons.account_box_rounded,
                    title: 'Teacher Profile',
                    onTap: () => Get.toNamed(AppRoutes.teacherProfile),
                  ),
                  _buildNavItem(
                    icon: Icons.checklist_rounded,
                    title: 'Attendance',
                    onTap: () => Get.toNamed(AppRoutes.classTeacherAttendance),
                  ),
                  _buildNavItem(
                    icon: Icons.pie_chart_outline,
                    title: 'Report Card',
                    onTap: () => Get.toNamed(AppRoutes.reportCard),
                  ),
                  _buildNavItem(
                    icon: Icons.assignment_rounded,
                    title: 'Subject Report',
                    onTap: () => Get.toNamed(AppRoutes.subjectReport),
                  ),
                  _buildNavItem(
                    icon: Icons.people_rounded,
                    title: 'Student List',
                    onTap: () => Get.toNamed(AppRoutes.studentsList),
                  ),
                  _buildNavItem(
                    icon: Icons.assignment_rounded,
                    title: 'Assignment',
                    onTap: () => Get.toNamed(AppRoutes.assignments),
                  ),
                  _buildNavItem(
                    icon: Icons.calendar_today_rounded,
                    title: 'Exam Timetable',
                    onTap: () => Get.toNamed(AppRoutes.createExamTimetable),
                  ),
                  _buildNavItem(
                    icon: Icons.school_rounded,
                    title: 'Teacher Leave',
                    onTap: () => Get.toNamed('/teacher-leave'),
                  ),
                  _buildNavItem(
                    icon: Icons.report_rounded,
                    title: 'All Complaint',
                    onTap: () => Get.toNamed(AppRoutes.studentComplain),
                  ),
                  _buildNavItem(
                    icon: Icons.schedule_rounded,
                    title: 'My Time Table',
                    onTap: () => Get.toNamed(AppRoutes.teacherTimeTable),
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

  Widget _buildHeader(String role) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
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
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Icon(
                      Icons.school_rounded,
                      color: Colors.blue,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EduPortal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'School Management System',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.person_rounded, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      role,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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

  Widget _buildNavItem({
    required IconData icon,
    required String title,
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue.withOpacity(0.1) : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Colors.blue : Colors.grey,
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.blue : Colors.black87,
            fontSize: 16,
          ),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildLogoutItem() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: ListTile(
        leading: Icon(Icons.logout_rounded, color: Colors.red, size: 24),
        title: Text(
          'Logout',
          style: TextStyle(
            color: Colors.red,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        onTap: onLogoutTap,
      ),
    );
  }
}
