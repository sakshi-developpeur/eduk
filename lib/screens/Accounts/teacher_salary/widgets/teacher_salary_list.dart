import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/teacher_salary_controller.dart';
import '../../../../data_modal/teacher_salary_models.dart';
import 'teacher_salary_card.dart';

class TeacherSalaryList extends StatelessWidget {
  final TeacherSalaryController controller;

  const TeacherSalaryList({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredTeachers.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64.sp,
                color: AppColor.textSecondary.withOpacity(0.5),
              ),
              Spacing.h(16),
              Text(
                'No teachers found',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacing.h(8),
              Text(
                'Try adjusting your search or filter criteria',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        padding: AppPaddings.all(16),
        itemCount: controller.filteredTeachers.length,
        itemBuilder: (context, index) {
          final teacher = controller.filteredTeachers[index];
          return TeacherSalaryCard(
            teacher: teacher,
            onTap: () => _showTeacherDetails(teacher),
          );
        },
      );
    });
  }

  void _showTeacherDetails(TeacherSalaryModel teacher) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.8),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: AppMargin.only(top: 8),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColor.textSecondary.withOpacity(0.3),
                borderRadius: AppRadius.all(2),
              ),
            ),

            // Header
            Container(
              padding: AppPaddings.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30.r,
                    backgroundColor: AppColor.primaryColor,
                    child: Text(
                      teacher.firstName.isNotEmpty
                          ? teacher.firstName[0].toUpperCase()
                          : 'T',
                      style: MyTextTheme.veryLargeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Spacing.w(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          teacher.fullName,
                          style: MyTextTheme.largeBCB.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          teacher.teacherCode,
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.textSecondary,
                          ),
                        ),
                        if (teacher.isClassTeacher)
                          Container(
                            margin: AppMargin.only(top: 4),
                            padding: AppPaddings.symmetric(h: 8, v: 2),
                            decoration: BoxDecoration(
                              color: AppColor.primaryColor.withOpacity(0.1),
                              borderRadius: AppRadius.all(12),
                            ),
                            child: Text(
                              'Class Teacher',
                              style: MyTextTheme.smallBCB.copyWith(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Details
            Expanded(
              child: SingleChildScrollView(
                padding: AppPaddings.horizontal(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailSection('Personal Information', [
                      _buildDetailRow('Email', teacher.email),
                      _buildDetailRow('Contact', teacher.contact),
                      _buildDetailRow('DOB', teacher.dob),
                      _buildDetailRow('Gender', teacher.gender),
                      _buildDetailRow('Blood Group', teacher.bloodGroup),
                      _buildDetailRow('Marital Status', teacher.maritalStatus),
                    ]),

                    _buildDetailSection('Academic Information', [
                      _buildDetailRow('Highest Degree', teacher.highestDegree),
                      _buildDetailRow('Specialization', teacher.specialization),
                      _buildDetailRow('Experience', teacher.experienceDisplay),
                      _buildDetailRow('Major Subject', teacher.majorSubject),
                      _buildDetailRow('Minor Subject', teacher.minorSubject),
                      _buildDetailRow(
                        'Class Assignment',
                        teacher.classSectionDisplay,
                      ),
                    ]),

                    _buildDetailSection('Salary Information', [
                      _buildDetailRow(
                        'Basic Salary',
                        '₹${teacher.basicSalary.toStringAsFixed(0)}',
                      ),
                      _buildDetailRow(
                        'Allowance',
                        '₹${teacher.allowance.toStringAsFixed(0)}',
                      ),
                      _buildDetailRow(
                        'Total Salary',
                        '₹${teacher.totalSalary.toStringAsFixed(0)}',
                      ),
                      _buildDetailRow('Bank Name', teacher.bankName),
                      _buildDetailRow(
                        'Account Number',
                        teacher.accountNumber.toString(),
                      ),
                      _buildDetailRow('IFSC Code', teacher.ifscCode),
                    ]),

                    _buildDetailSection('Additional Information', [
                      _buildDetailRow('Skills', teacher.skills),
                      _buildDetailRow(
                        'Monthly Leave Quota',
                        teacher.monthlyPaidLeaveQuota?.toString() ??
                            'Not specified',
                      ),
                      _buildDetailRow(
                        'Status',
                        teacher.isActive ? 'Active' : 'Inactive',
                      ),
                    ]),

                    Spacing.h(16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Container(
      margin: AppMargin.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: MyTextTheme.mediumBCB.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(8),
          Container(
            padding: AppPaddings.all(12),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(8),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: AppPaddings.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              label,
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
