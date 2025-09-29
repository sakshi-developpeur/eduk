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
import 'package:venture_edu_pro/data_modal/get_all_student_complain.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/controller/all_complain_controller.dart';

class AllComplainView extends BasePage<AllComplainController> {
  const AllComplainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Add Complain'),
        icon: Icon(Icons.add),
        onPressed: () async {
          var res = await Get.toNamed(AppRoutes.submitStudentComplain);
          if (res == true) {
            controller.fetchComplains();
          }
        },
      ),
      backgroundColor: AppColor.scaffoldBackground,
      appBar: MyAppbar(title: 'Student Complaints', centerTile: true),
      body: Obx(() {
        if (controller.isLoading) {
          return LoadingWidget();
        }

        if (controller.complainList.isEmpty) {
          return NoDataFoundWidget();
        }

        return RefreshIndicator(
          onRefresh: controller.fetchComplains,
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header Section with Gradient
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColor.primaryColor, AppColor.primaryDark],
                    ),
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
                          'Complaint Management',
                          style: MyTextTheme.largeBCB.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 26,
                          ),
                        ),
                        Spacing.h(8),
                        Text(
                          'Monitor and track student complaints',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Spacing.h(24),

                        // Summary Cards
                        _buildSummarySection(),
                      ],
                    ),
                  ),
                ),

                Spacing.h(20),

                // Complaints Section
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
                            'Recent Complaints',
                            style: MyTextTheme.largeBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          Container(
                            padding: AppPaddings.symmetric(h: 12, v: 6),
                            decoration: BoxDecoration(
                              color: AppColor.primaryContainer,
                              borderRadius: AppRadius.all(20),
                            ),
                            child: Text(
                              '${controller.complainList.length} Total',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacing.h(16),

                      // Complaints List
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.complainList.length,
                        separatorBuilder: (context, index) => Spacing.h(16),
                        itemBuilder: (context, index) {
                          final complaint = controller.complainList[index];
                          return _buildComplaintCard(complaint, index);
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

  Widget _buildSummarySection() {
    final totalComplaints = controller.complainList.length;
    final behavioralComplaints = controller.complainList
        .where((c) => c.category?.toLowerCase() == 'behavioral')
        .length;
    final academicComplaints = controller.complainList
        .where((c) => c.category?.toLowerCase() == 'academic')
        .length;
    final otherComplaints =
        totalComplaints - behavioralComplaints - academicComplaints;

    return Column(
      children: [
        // Main stats card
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
                blurRadius: 15,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      totalComplaints.toString(),
                      style: MyTextTheme.largeBCB.copyWith(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      'Total Complaints',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white.withOpacity(0.9),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(16),
                ),
                child: Icon(
                  Icons.report_problem_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ],
          ),
        ),

        Spacing.h(16),

        // Category breakdown
        Row(
          children: [
            Expanded(
              child: _buildCategoryCard(
                'Behavioral',
                behavioralComplaints,
                AppColor.errorColor,
                Icons.psychology_rounded,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: _buildCategoryCard(
                'Academic',
                academicComplaints,
                AppColor.infoColor,
                Icons.school_rounded,
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: _buildCategoryCard(
                'Others',
                otherComplaints,
                AppColor.warningColor,
                Icons.more_horiz_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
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
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          Spacing.h(8),
          Text(
            count.toString(),
            style: MyTextTheme.mediumBCB.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Spacing.h(2),
          Text(
            title,
            style: MyTextTheme.smallBCB.copyWith(
              color: Colors.white.withOpacity(0.8),
              fontWeight: FontWeight.w500,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildComplaintCard(GetAllStudentComplain complaint, int index) {
    Color categoryColor = _getCategoryColor(complaint.category);
    Color subjectColor = _getSubjectColor(complaint.subject);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(20),
        boxShadow: [
          BoxShadow(
            color: categoryColor.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: AppColor.shadowColor,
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
                    categoryColor.withOpacity(0.1),
                    categoryColor.withOpacity(0.05),
                  ],
                ),
                border: Border(
                  left: BorderSide(color: categoryColor, width: 4),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _buildCategoryChip(
                              complaint.category,
                              categoryColor,
                            ),
                            Spacing.w(8),
                            _buildSubjectChip(complaint.subject, subjectColor),
                          ],
                        ),
                        Spacing.h(8),
                        Text(
                          'Complaint #${complaint.complaintId}',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: AppPaddings.all(8),
                    decoration: BoxDecoration(
                      color: categoryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(12),
                    ),
                    child: Icon(
                      _getCategoryIcon(complaint.category),
                      color: categoryColor,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            // Content Section
            Padding(
              padding: AppPaddings.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Student Info Section
                  Container(
                    width: double.infinity,
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColor.primaryContainer,
                          AppColor.primaryContainer.withOpacity(0.5),
                        ],
                      ),
                      borderRadius: AppRadius.all(16),
                      border: Border.all(
                        color: AppColor.primaryColor.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: AppPaddings.all(10),
                          decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: AppRadius.all(12),
                          ),
                          child: Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        Spacing.w(12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                complaint.studentName ?? 'Unknown Student',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: AppColor.textPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacing.h(2),
                              Text(
                                'Class ${complaint.className} - ${complaint.sectionName}',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: AppColor.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Spacing.h(16),

                  // Description Section
                  Container(
                    width: double.infinity,
                    padding: AppPaddings.all(16),
                    decoration: BoxDecoration(
                      color: AppColor.cardColor,
                      borderRadius: AppRadius.all(16),
                      border: Border.all(color: AppColor.borderColor),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.description_rounded,
                              color: AppColor.textSecondary,
                              size: 18,
                            ),
                            Spacing.w(8),
                            Text(
                              'Description',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Spacing.h(8),
                        Text(
                          complaint.description ?? 'No description provided',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Spacing.h(16),

                  // Details Grid
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailTile(
                          Icons.calendar_today_rounded,
                          'Incident Date',
                          _formatDate(complaint.incidentDate),
                          AppColor.infoColor,
                        ),
                      ),
                      Spacing.w(12),
                      Expanded(
                        child: _buildDetailTile(
                          Icons.person_pin_rounded,
                          'Teacher ID',
                          '#${complaint.teacherId}',
                          AppColor.successColor,
                        ),
                      ),
                    ],
                  ),

                  if (complaint.actionTaken != null &&
                      complaint.actionTaken!.isNotEmpty) ...[
                    Spacing.h(16),
                    Container(
                      width: double.infinity,
                      padding: AppPaddings.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColor.accentContainer,
                            AppColor.accentContainer.withOpacity(0.5),
                          ],
                        ),
                        borderRadius: AppRadius.all(16),
                        border: Border.all(
                          color: AppColor.accentColor.withOpacity(0.3),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: AppPaddings.all(6),
                                decoration: BoxDecoration(
                                  color: AppColor.accentColor,
                                  borderRadius: AppRadius.all(8),
                                ),
                                child: Icon(
                                  Icons.check_circle_rounded,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                              Spacing.w(8),
                              Text(
                                'Action Taken',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: AppColor.accentColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          Spacing.h(8),
                          Text(
                            complaint.actionTaken!,
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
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

  Widget _buildCategoryChip(String? category, Color color) {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        category?.toUpperCase() ?? 'OTHER',
        style: MyTextTheme.smallBCB.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }

  Widget _buildSubjectChip(String? subject, Color color) {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        subject?.toUpperCase() ?? 'GENERAL',
        style: MyTextTheme.smallBCB.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }

  Widget _buildDetailTile(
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
          Spacing.h(6),
          Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w600,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Spacing.h(2),
          Text(
            value,
            style: MyTextTheme.smallBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'behavioral':
        return AppColor.errorColor;
      case 'academic':
        return AppColor.infoColor;
      case 'disciplinary':
        return AppColor.warningColor;
      default:
        return AppColor.primaryColor;
    }
  }

  Color _getSubjectColor(String? subject) {
    switch (subject?.toLowerCase()) {
      case 'math':
      case 'mathematics':
        return AppColor.mathColor;
      case 'science':
        return AppColor.scienceColor;
      case 'english':
        return AppColor.englishColor;
      case 'history':
        return AppColor.historyColor;
      case 'art':
        return AppColor.artColor;
      case 'pe':
      case 'physical education':
        return AppColor.peColor;
      case 'music':
        return AppColor.musicColor;
      case 'computer':
        return AppColor.computerColor;
      default:
        return AppColor.secondaryColor;
    }
  }

  IconData _getCategoryIcon(String? category) {
    switch (category?.toLowerCase()) {
      case 'behavioral':
        return Icons.psychology_rounded;
      case 'academic':
        return Icons.school_rounded;
      case 'disciplinary':
        return Icons.gavel_rounded;
      default:
        return Icons.report_problem_rounded;
    }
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
