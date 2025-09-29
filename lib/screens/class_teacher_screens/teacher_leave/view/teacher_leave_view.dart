import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/controller/teacher_leave_controller.dart';

class TeacherLeaveView extends BasePage<TeacherLeaveController> {
  const TeacherLeaveView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var res = await Get.toNamed(AppRoutes.addTeacherLeave);
          if (res == true) {
            controller.fetchLeaveTypes();
          }
        },
        backgroundColor: AppColor.primaryColor,
        tooltip: 'Add Leave Request',
        child: Icon(Icons.add, color: Colors.white),
      ),
      appBar: MyAppbar(title: 'Teacher Leave', centerTile: true),
      body: Obx(() {
        if (controller.isLoading) {
          return LoadingWidget();
        }

        if (controller.leaveTypes.isEmpty) {
          return NoDataFoundWidget();
        }

        return RefreshIndicator(
          onRefresh: controller.fetchLeaveTypes,
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header Section with Gradient
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: AppPaddings.symmetric(h: 20, v: 24),
                    child: Column(
                      children: [
                        // Welcome Text
                        Text(
                          'Leave Management',
                          style: MyTextTheme.largeBCB.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                        Spacing.h(8),
                        Text(
                          'Track your leave requests status',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Spacing.h(24),

                        // Enhanced Summary Cards
                        _buildModernSummaryCards(),
                      ],
                    ),
                  ),
                ),

                Spacing.h(20),

                // Leave Requests Section
                Padding(
                  padding: AppPaddings.symmetric(h: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 24,
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor,
                              borderRadius: AppRadius.all(2),
                            ),
                          ),
                          Spacing.w(12),
                          Text(
                            'Recent Requests',
                            style: MyTextTheme.largeBCB.copyWith(
                              color: Colors.grey[800],
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Spacing.h(16),

                      // Modern Leave Cards
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.leaveTypes.length,
                        separatorBuilder: (context, index) => Spacing.h(16),
                        itemBuilder: (context, index) {
                          final leave = controller.leaveTypes[index];
                          return _buildModernLeaveCard(leave, index);
                        },
                      ),

                      Spacing.h(24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildModernSummaryCards() {
    final approved = controller.leaveTypes
        .where((l) => l.status == 'approved')
        .length;
    final pending = controller.leaveTypes
        .where((l) => l.status == 'pending')
        .length;
    final rejected = controller.leaveTypes
        .where((l) => l.status == 'rejected')
        .length;
    final total = controller.leaveTypes.length;

    return Column(
      children: [
        // Total requests card
        Container(
          width: double.infinity,
          padding: AppPaddings.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: AppRadius.all(20),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                total.toString(),
                style: MyTextTheme.largeBCB.copyWith(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Spacing.h(4),
              Text(
                'Total Requests',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        Spacing.h(16),

        // Status breakdown
        Row(
          children: [
            Expanded(
              child: _buildModernStatusCard(
                'Approved',
                approved,
                Colors.green,
                Icons.check_circle_rounded,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: _buildModernStatusCard(
                'Pending',
                pending,
                Colors.amber,
                Icons.schedule_rounded,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: _buildModernStatusCard(
                'Rejected',
                rejected,
                Colors.red,
                Icons.cancel_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildModernStatusCard(
    String title,
    int count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: AppRadius.all(16),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: AppRadius.all(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          Spacing.h(8),
          Text(
            count.toString(),
            style: MyTextTheme.mediumBCB.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Spacing.h(2),
          Text(
            title,
            style: MyTextTheme.smallBCB.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontWeight: FontWeight.w500,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildModernLeaveCard(GetAllTeacherLeaveById leave, int index) {
    final isApproved = leave.status?.toLowerCase() == 'approved';
    final isPending = leave.status?.toLowerCase() == 'pending';

    Color primaryColor = isApproved
        ? Colors.green
        : isPending
        ? Colors.orange
        : Colors.red;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: AppRadius.all(20),
        child: Column(
          children: [
            // Header with gradient
            Container(
              width: double.infinity,
              padding: AppPaddings.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    primaryColor.withOpacity(0.1),
                    primaryColor.withOpacity(0.05),
                  ],
                ),
                border: Border(left: BorderSide(color: primaryColor, width: 4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              leave.leaveType ?? 'Unknown Leave Type',
                              style: MyTextTheme.largeBCB.copyWith(
                                color: Colors.grey[800],
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Spacing.h(4),
                            Text(
                              'Request #${leave.leaveId}',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildEnhancedStatusChip(leave.status, primaryColor),
                    ],
                  ),
                ],
              ),
            ),

            // Content Section
            Padding(
              padding: AppPaddings.all(20),
              child: Column(
                children: [
                  // Date Range with enhanced design
                  Container(
                    width: double.infinity,
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.blue.withOpacity(0.1),
                          Colors.purple.withOpacity(0.05),
                        ],
                      ),
                      borderRadius: AppRadius.all(16),
                      border: Border.all(color: Colors.blue.withOpacity(0.2)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: AppPaddings.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: AppRadius.all(10),
                          ),
                          child: Icon(
                            Icons.calendar_month_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        Spacing.w(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Leave Duration',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Spacing.h(2),
                              Text(
                                '${_formatDate(leave.fromDate)} - ${_formatDate(leave.toDate)}',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: Colors.grey[800],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Spacing.h(16),

                  // Info Grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoTile(
                          Icons.event_note_rounded,
                          'Duration',
                          '${leave.noOfDays} day${leave.noOfDays == 1 ? '' : 's'}',
                          Colors.indigo,
                        ),
                      ),
                      Spacing.w(12),
                      Expanded(
                        child: _buildInfoTile(
                          Icons.schedule_rounded,
                          'Requested',
                          _formatDate(leave.requestDate),
                          Colors.teal,
                        ),
                      ),
                    ],
                  ),

                  if (leave.reason != null && leave.reason!.isNotEmpty) ...[
                    Spacing.h(16),
                    Container(
                      width: double.infinity,
                      padding: AppPaddings.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: AppRadius.all(16),
                        border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.note_alt_rounded,
                                color: Colors.grey[600],
                                size: 18,
                              ),
                              Spacing.w(8),
                              Text(
                                'Reason',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Spacing.h(8),
                          Text(
                            leave.reason!,
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: AppRadius.all(8),
            ),
            child: Icon(icon, color: Colors.white, size: 16),
          ),
          Spacing.h(8),
          Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          Spacing.h(2),
          Text(
            value,
            style: MyTextTheme.smallBCB.copyWith(
              color: Colors.grey[800],
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedStatusChip(String? status, Color primaryColor) {
    IconData icon;
    String statusText;

    switch (status?.toLowerCase()) {
      case 'approved':
        icon = Icons.check_circle_rounded;
        statusText = 'APPROVED';
        break;
      case 'pending':
        icon = Icons.schedule_rounded;
        statusText = 'PENDING';
        break;
      case 'rejected':
        icon = Icons.cancel_rounded;
        statusText = 'REJECTED';
        break;
      default:
        icon = Icons.help_rounded;
        statusText = 'UNKNOWN';
    }

    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryColor, primaryColor.withOpacity(0.8)],
        ),
        borderRadius: AppRadius.all(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          Spacing.w(6),
          Text(
            statusText,
            style: MyTextTheme.smallBCB.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return 'N/A';
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return '${date.day} ${months[date.month - 1]} ${date.year}';
    } catch (e) {
      return dateString;
    }
  }
}
