import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../app_manager/loading_widget.dart';
import '../../app_manager/utils/app_color.dart';
import '../../app_manager/common/my_text_theme.dart';
import '../../core/base/baseController.dart';
import '../../core/value/dimension.dart';
import '../../core/role/role_manager.dart';
import 'dashboard_controller.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/notice_card.dart';
import 'widgets/event_card.dart';
import 'widgets/complaint_card.dart';
import 'widgets/role_specific_content.dart';
import 'widgets/role_drawer.dart';

class DashboardView extends BasePage<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      key: controller.scaffoldKey,
      drawer: _buildDrawer(),
      body: SafeArea(
        child: GetBuilder<DashboardController>(
          builder: (controller) {
            if (controller.isLoading) {
              return const LoadingWidget();
            }

            return RefreshIndicator(
              onRefresh: controller.refreshDashboard,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    // Dashboard Header
                    DashboardHeader(
                      title: controller.getRoleTitle(),
                      welcomeMessage: controller.getWelcomeMessage(),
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
                          // Role-specific content
                          RoleSpecificContent(
                            role: controller.selectedRole.value.name,
                            stats: controller.dashboardStats.value,
                            notices: controller.notices,
                            events: controller.events,
                            complaints: controller.complaints,
                          ),

                          Spacing.h(24),

                          // Notices Section
                          if (controller.notices.isNotEmpty) ...[
                            _buildSectionHeader(
                              'Latest Notices',
                              Icons.notifications_rounded,
                              AppColor.infoColor,
                              () {
                                // Navigate based on user role
                                if (controller.selectedRole.value.name == 'ADMIN') {
                                  controller.pushRoute(AppRoutes.noticeApproval);
                                } else {
                                  controller.pushRoute(
                                    AppRoutes.notice,
                                    arguments: {'notices': controller.notices},
                                  );
                                }
                              },
                            ),
                            Spacing.h(12),
                            ...controller.notices
                                .take(3)
                                .map(
                                  (notice) => NoticeCard(
                                    key: ValueKey('main_notice_${notice.noticeId}'),
                                    notice: notice,
                                    onTap: () {
                                      // Handle notice tap
                                    },
                                  ),
                                ),
                            Spacing.h(24),
                          ],

                          // Events Section
                          if (controller.events.isNotEmpty) ...[
                            _buildSectionHeader(
                              'Upcoming Events',
                              Icons.event_rounded,
                              AppColor.warningColor,
                              () {
                                // Navigate based on user role
                                if (controller.selectedRole.value.name == 'ADMIN') {
                                  controller.pushRoute(AppRoutes.events);
                                } else {
                                  controller.pushRoute(
                                    AppRoutes.events,
                                    arguments: {'events': controller.events},
                                  );
                                }
                              },
                            ),
                            Spacing.h(12),
                            ...controller.events
                                .take(3)
                                .map(
                                  (event) => EventCard(
                                    key: ValueKey('main_event_${event.eventId}'),
                                    event: event,
                                    onTap: () {
                                      // Handle event tap
                                    },
                                  ),
                                ),
                            Spacing.h(24),
                          ],

                          // Complaints Section (for students)
                          if (controller.selectedRole.value ==
                                  UserRole.STUDENT &&
                              controller.complaints.isNotEmpty) ...[
                            _buildSectionHeader(
                              'My Complaints',
                              Icons.report_problem_rounded,
                              AppColor.errorColor,
                              () {
                                // Navigate to all complaints
                              },
                            ),
                            Spacing.h(12),
                            ...controller.complaints
                                .take(3)
                                .map(
                                  (complaint) => ComplaintCard(
                                    complaint: complaint,
                                    onTap: () {
                                      // Handle complaint tap
                                    },
                                  ),
                                ),
                            Spacing.h(24),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    String title,
    IconData icon,
    Color color,
    VoidCallback? onTap,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: AppPaddings.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: AppRadius.all(8),
              ),
              child: Icon(icon, color: color, size: 20.w),
            ),
            Spacing.w(12),
            Text(
              title,
              style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
            ),
          ],
        ),
        if (onTap != null)
          GestureDetector(
            onTap: onTap,
            child: Text(
              'View All',
              style: MyTextTheme.mediumBCB.copyWith(color: color),
            ),
          ),
      ],
    );
  }

  Widget _buildDrawer() {
    return RoleDrawer(
      onDashboardTap: () {},
      onLogoutTap: () {
        Get.back();
        // Handle logout
        UserData().removeUserData();
      },
    );
  }
}
