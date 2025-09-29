import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../data_modal/student_record_models.dart';

class StudentRecordCard extends StatelessWidget {
  final StudentRecordModel student;
  final VoidCallback? onTap;

  const StudentRecordCard({Key? key, required this.student, this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.textPrimary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.all(12),
          child: Padding(
            padding: AppPaddings.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row
                Row(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 24.r,
                      backgroundColor: AppColor.primaryColor,
                      child: Text(
                        student.firstName.isNotEmpty
                            ? student.firstName[0].toUpperCase()
                            : 'S',
                        style: MyTextTheme.largeBCB.copyWith(
                          color: AppColor.surfaceColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Spacing.w(12),

                    // Name and details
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
                          Spacing.h(2),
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

                    // Status indicator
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
                          fontSize: 10.sp,
                        ),
                      ),
                    ),
                  ],
                ),

                Spacing.h(12),

                // Student info
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.person,
                        'Gender',
                        student.gender,
                        AppColor.primaryColor,
                      ),
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.cake,
                        'Age',
                        student.ageDisplay,
                        AppColor.secondaryColor,
                      ),
                    ),
                  ],
                ),

                Spacing.h(12),

                // Contact and academic info
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.phone,
                        'Contact',
                        student.mobileNumber,
                        AppColor.textSecondary,
                      ),
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.email,
                        'Email',
                        student.email,
                        AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),

                Spacing.h(12),

                // Additional services
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: AppColor.backgroundColor,
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildServiceItem(
                          'Transport',
                          student.transportRequired
                              ? 'Required'
                              : 'Not Required',
                          student.transportRequired
                              ? AppColor.successColor
                              : AppColor.textSecondary,
                          Icons.directions_bus,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 30.h,
                        color: AppColor.textSecondary.withOpacity(0.3),
                      ),
                      Expanded(
                        child: _buildServiceItem(
                          'Hostel',
                          student.hostelRequired ? 'Required' : 'Not Required',
                          student.hostelRequired
                              ? AppColor.successColor
                              : AppColor.textSecondary,
                          Icons.home,
                        ),
                      ),
                    ],
                  ),
                ),

                Spacing.h(8),

                // Parent info
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.family_restroom,
                        'Father',
                        student.fatherName.isNotEmpty
                            ? student.fatherName
                            : 'N/A',
                        AppColor.textSecondary,
                      ),
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.family_restroom,
                        'Mother',
                        student.motherName.isNotEmpty
                            ? student.motherName
                            : 'N/A',
                        AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: color),
        Spacing.w(4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 10.sp,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              Text(
                value,
                style: MyTextTheme.smallBCB.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11.sp,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServiceItem(
    String label,
    String value,
    Color color,
    IconData icon,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16.sp, color: color),
            Spacing.w(4),
            Flexible(
              child: Text(
                label,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 10.sp,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
        Spacing.h(2),
        Text(
          value,
          style: MyTextTheme.mediumBCB.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 12.sp,
          ),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ],
    );
  }
}
