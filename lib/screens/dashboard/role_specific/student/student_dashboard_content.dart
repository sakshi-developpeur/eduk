import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/screens/dashboard/dashboard_controller.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../../Student/student_fee_status/services/fee_status_service.dart';
import '../../widgets/stats_card.dart';

class StudentDashboardContent extends StatefulWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const StudentDashboardContent({
    super.key,
    required this.stats,
    required this.notices,
    required this.events,
    required this.complaints,
  });

  @override
  State<StudentDashboardContent> createState() =>
      _StudentDashboardContentState();
}

class _StudentDashboardContentState extends State<StudentDashboardContent> {
  final FeeStatusService _feeStatusService = FeeStatusService();
  Map<String, dynamic> feeSummary = {};
  bool isLoadingFees = false;

  @override
  void initState() {
    super.initState();
    _loadFeeSummary();
  }

  Future<void> _loadFeeSummary() async {
    setState(() {
      isLoadingFees = true;
    });

    try {
      final summary = await _feeStatusService.getFeeSummary();
      setState(() {
        feeSummary = summary;
      });
    } catch (e) {
      print('Error loading fee summary: $e');
    } finally {
      setState(() {
        isLoadingFees = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Student-specific stats
        _buildStudentStats(),

        Spacing.h(24),

        // Fees summary
        _buildFeesSummary(),

        Spacing.h(24),

        // Quick actions
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildStudentStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: Obx(
                () => StatsCard(
                  title: 'Attendance',
                  value:
                      '${Get.find<DashboardController>().attendanceRate.value.toStringAsFixed(2)}%',
                  icon: Icons.check_circle_rounded,
                  color: AppColor.successColor,
                  subtitle: 'This month',
                ),
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${widget.events.length}',
                icon: Icons.event_rounded,
                color: AppColor.infoColor,
                subtitle: 'Upcoming',
              ),
            ),
          ],
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Complaints',
                value: '${widget.complaints.length}',
                icon: Icons.report_problem_rounded,
                color: AppColor.warningColor,
                subtitle: 'Total submitted',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Notices',
                value: '${widget.notices.length}',
                icon: Icons.notifications_rounded,
                color: AppColor.primaryColor,
                subtitle: 'Unread',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeesSummary() {
    // Show loading state or use dynamic data from API
    final totalFees = feeSummary['totalFees'] ?? widget.stats.totalFees ?? 0;
    final paidFees = feeSummary['paidFees'] ?? widget.stats.paidFees ?? 0;
    final pendingFees =
        feeSummary['pendingFees'] ?? widget.stats.pendingFees ?? 0;
    final paymentProgress = feeSummary['paymentProgress'] ?? 0;

    if (totalFees == 0 && !isLoadingFees) return const SizedBox.shrink();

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
                Icons.payment_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Expanded(
                child: Text(
                  'Fees Summary',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
              if (isLoadingFees)
                SizedBox(
                  width: 16.w,
                  height: 16.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColor.primaryColor,
                  ),
                ),
              if (!isLoadingFees)
                GestureDetector(
                  onTap: _loadFeeSummary,
                  child: Icon(
                    Icons.refresh_rounded,
                    color: AppColor.primaryColor,
                    size: 20.w,
                  ),
                ),
            ],
          ),

          Spacing.h(16),

          // Fees breakdown
          Row(
            children: [
              _buildFeesItem(
                'Total Fees',
                '₹$totalFees',
                AppColor.textSecondary,
                Icons.account_balance_wallet_rounded,
              ),
              Spacing.w(16),
              _buildFeesItem(
                'Paid',
                '₹$paidFees',
                AppColor.successColor,
                Icons.check_circle_rounded,
              ),
              Spacing.w(16),
              _buildFeesItem(
                'Pending',
                '₹$pendingFees',
                AppColor.warningColor,
                Icons.pending_rounded,
              ),
            ],
          ),

          Spacing.h(16),

          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Payment Progress',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  Text(
                    '$paymentProgress%',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ],
              ),
              Spacing.h(8),
              Container(
                height: 8.h,
                decoration: BoxDecoration(
                  color: AppColor.borderColor,
                  borderRadius: AppRadius.all(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: paymentProgress / 100,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: AppRadius.all(4),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Additional fee status info
          if (feeSummary.isNotEmpty) ...[
            Spacing.h(12),
            Container(
              padding: AppPaddings.all(8),
              decoration: BoxDecoration(
                color: _getStatusColor(feeSummary['status']).withOpacity(0.1),
                borderRadius: AppRadius.all(6),
              ),
              child: Row(
                children: [
                  Icon(
                    _getStatusIcon(feeSummary['status']),
                    color: _getStatusColor(feeSummary['status']),
                    size: 16.w,
                  ),
                  Spacing.w(6),
                  Text(
                    'Status: ${feeSummary['status']}',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: _getStatusColor(feeSummary['status']),
                    ),
                  ),
                  const Spacer(),
                  if (feeSummary['lastPaymentDate'] != null)
                    Text(
                      'Last: ${feeSummary['lastPaymentDate']}',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFeesItem(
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

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 1.2,
          ),
          itemCount: _getStudentActions().length,
          itemBuilder: (context, index) {
            final action = _getStudentActions()[index];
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
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32.w),
            Spacing.h(8),
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getStudentActions() {
    return [
      {
        'title': 'View Profile',
        'icon': Icons.person_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentProfile),
      },
      {
        'title': 'Check Attendance',
        'icon': Icons.checklist_rounded,
        'color': AppColor.successColor,
        'onTap': () => Get.toNamed(AppRoutes.studentAttendance),
      },
      {
        'title': 'View Timetable',
        'icon': Icons.schedule_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.toNamed(AppRoutes.studentTimetable),
      },
      {
        'title': 'Pay Fees',
        'icon': Icons.payment_rounded,
        'color': AppColor.warningColor,
        'onTap': () {
          // Navigate to fee status screen
          Get.toNamed(AppRoutes.studentFeeStatus);
        },
      },
      {
        'title': 'Submit Complaint',
        'icon': Icons.report_problem_rounded,
        'color': AppColor.errorColor,
        'onTap': () {},
      },
      {
        'title': 'View Reports',
        'icon': Icons.analytics_rounded,
        'color': AppColor.secondaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentExamResult),
      },
      {
        'title': 'My Homework',
        'icon': Icons.assignment_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentHomework),
      },
      {
        'title': 'Exam Date Sheet',
        'icon': Icons.calendar_today_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.toNamed(AppRoutes.studentExamDateSheet),
      },
    ];
  }

  // Helper methods for fee status
  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'paid':
        return AppColor.successColor;
      case 'partial':
        return AppColor.warningColor;
      case 'pending':
        return AppColor.errorColor;
      default:
        return AppColor.textSecondary;
    }
  }

  IconData _getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'paid':
        return Icons.check_circle_rounded;
      case 'partial':
        return Icons.schedule_rounded;
      case 'pending':
        return Icons.pending_rounded;
      default:
        return Icons.info_rounded;
    }
  }
}
