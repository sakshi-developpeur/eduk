import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/student_record_controller.dart';
import '../../../../data_modal/student_record_models.dart';
import 'student_record_card.dart';

class StudentRecordList extends StatelessWidget {
  final StudentRecordController controller;

  const StudentRecordList({Key? key, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.filteredStudents.isEmpty) {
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
                'No students found',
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

      return Column(
        children: [
          // Results count header
          Container(
            width: double.infinity,
            padding: AppPaddings.all(16),
            color: AppColor.backgroundColor,
            child: Text(
              'Showing ${controller.filteredStudentsCount} of ${controller.totalStudentsCount} students',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Student list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: AppPaddings.horizontal(16),
            itemCount: controller.filteredStudents.length,
            itemBuilder: (context, index) {
              final student = controller.filteredStudents[index];
              return StudentRecordCard(
                student: student,
                onTap: () => _showStudentDetails(student),
              );
            },
          ),
        ],
      );
    });
  }

  void _showStudentDetails(StudentRecordModel student) {
    Get.bottomSheet(
      Container(
        constraints: BoxConstraints(maxHeight: Get.height * 0.85),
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
                      student.firstName.isNotEmpty
                          ? student.firstName[0].toUpperCase()
                          : 'S',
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
                          student.displayName,
                          style: MyTextTheme.largeBCB.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        Text(
                          student.studentCode,
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.textSecondary,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        Text(
                          student.classSectionDisplay,
                          style: MyTextTheme.smallBCB.copyWith(
                            color: AppColor.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: AppPaddings.symmetric(h: 8, v: 4),
                    decoration: BoxDecoration(
                      color: student.isActive
                          ? AppColor.successColor.withOpacity(0.1)
                          : AppColor.errorColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(12),
                    ),
                    child: Text(
                      student.isActive ? 'Active' : 'Inactive',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: student.isActive
                            ? AppColor.successColor
                            : AppColor.errorColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Details
            Flexible(
              child: SingleChildScrollView(
                padding: AppPaddings.horizontal(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailSection('Personal Information', [
                      _buildDetailRow(
                        'Admission Number',
                        student.admissionNumber,
                      ),
                      _buildDetailRow('Gender', student.gender),
                      _buildDetailRow('Date of Birth', student.dob),
                      _buildDetailRow('Age', student.ageDisplay),
                      _buildDetailRow('Blood Group', student.bloodGroup),
                      _buildDetailRow('Email', student.email),
                      _buildDetailRow('Mobile', student.mobileNumber),
                      _buildDetailRow('Aadhar Number', student.aadharNumber),
                    ]),

                    _buildDetailSection('Address Information', [
                      _buildDetailRow(
                        'Current Address',
                        student.addressDisplay,
                      ),
                      _buildDetailRow(
                        'Permanent Address',
                        student.sameAsCurrentAddress
                            ? 'Same as Current'
                            : '${student.permanentStreet}, ${student.permanentCity}, ${student.permanentState} ${student.permanentPincode}',
                      ),
                    ]),

                    _buildDetailSection('Parent Information', [
                      _buildDetailRow('Father', student.fatherInfo),
                      _buildDetailRow('Father Contact', student.fatherContact),
                      _buildDetailRow('Mother', student.motherInfo),
                      _buildDetailRow('Mother Contact', student.motherContact),
                      if (student.guardianName.isNotEmpty)
                        _buildDetailRow(
                          'Guardian',
                          '${student.guardianName} (${student.guardianContact})',
                        ),
                    ]),

                    _buildDetailSection('Academic Information', [
                      _buildDetailRow('Roll Number', student.rollNo.toString()),
                      _buildDetailRow('Admission Date', student.admissionDate),
                      _buildDetailRow(
                        'Previous School',
                        student.previousSchool.isNotEmpty
                            ? student.previousSchool
                            : 'N/A',
                      ),
                      _buildDetailRow(
                        'Previous Grade',
                        student.previousGrade.isNotEmpty
                            ? student.previousGrade
                            : 'N/A',
                      ),
                    ]),

                    _buildDetailSection('Additional Information', [
                      _buildDetailRow('Transport', student.transportInfo),
                      _buildDetailRow('Hostel', student.hostelInfo),
                      _buildDetailRow(
                        'Religion',
                        student.religion.isNotEmpty ? student.religion : 'N/A',
                      ),
                      _buildDetailRow(
                        'Disabled',
                        student.disabled ? 'Yes' : 'No',
                      ),
                      if (student.allergicToSomething.isNotEmpty)
                        _buildDetailRow(
                          'Allergies',
                          student.allergicToSomething,
                        ),
                      if (student.anyMeditationRegularly.isNotEmpty)
                        _buildDetailRow(
                          'Medication',
                          student.anyMeditationRegularly,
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
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCB.copyWith(fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
