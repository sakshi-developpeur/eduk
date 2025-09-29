import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../../../../../data_modal/teacher_models.dart';

class AllTeachersCard extends StatelessWidget {
  final TeacherModel teacher;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const AllTeachersCard({
    super.key,
    required this.teacher,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.all(12),
      child: Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          border: Border.all(
            color: AppColor.borderColor.withOpacity(0.5),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with avatar and basic info
            Row(
              children: [
                // Avatar
                Container(
                  width: 50.w,
                  height: 50.w,
                  decoration: BoxDecoration(
                    color: _getRoleColor(teacher.roles?.first).withOpacity(0.1),
                    borderRadius: AppRadius.all(25),
                    border: Border.all(
                      color: _getRoleColor(teacher.roles?.first),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      teacher.initials,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: _getRoleColor(teacher.roles?.first),
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),

                Spacing.w(12),

                // Basic info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        teacher.displayName,
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacing.h(2),
                      Text(
                        teacher.email ?? '',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacing.h(4),
                      Row(
                        children: [
                          _buildStatusChip(
                            teacher.roleDisplay,
                            _getRoleColor(teacher.roles?.first),
                          ),
                          Spacing.w(8),
                          _buildStatusChip(
                            teacher.gender ?? '',
                            _getGenderColor(teacher.gender),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Action buttons
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit();
                        break;
                      case 'delete':
                        onDelete();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_rounded,
                            size: 16.w,
                            color: AppColor.primaryColor,
                          ),
                          Spacing.w(8),
                          Text(
                            'Edit',
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_rounded,
                            size: 16.w,
                            color: AppColor.errorColor,
                          ),
                          Spacing.w(8),
                          Text(
                            'Delete',
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  child: Icon(
                    Icons.more_vert_rounded,
                    color: AppColor.textSecondary,
                    size: 20.w,
                  ),
                ),
              ],
            ),

            Spacing.h(16),

            // Details section
            Container(
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: AppColor.backgroundColor,
                borderRadius: AppRadius.all(8),
              ),
              child: Column(
                children: [
                  // Teaching details
                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          'Subject',
                          teacher.majorSubject ?? 'Not specified',
                          Icons.subject_rounded,
                        ),
                      ),
                      Spacing.w(12),
                      Expanded(
                        child: _buildDetailItem(
                          'Experience',
                          '${teacher.teachingExperience ?? '0'} years',
                          Icons.work_history_rounded,
                        ),
                      ),
                    ],
                  ),

                  Spacing.h(8),

                  Row(
                    children: [
                      Expanded(
                        child: _buildDetailItem(
                          'Degree',
                          teacher.highestDegree ?? 'Not specified',
                          Icons.school_rounded,
                        ),
                      ),
                      Spacing.w(12),
                      Expanded(
                        child: _buildDetailItem(
                          'Salary',
                          '₹${teacher.totalSalary}',
                          Icons.currency_rupee_rounded,
                        ),
                      ),
                    ],
                  ),

                  if (teacher.className != null &&
                      teacher.sectionName != null) ...[
                    Spacing.h(8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDetailItem(
                            'Class',
                            '${teacher.className} - ${teacher.sectionName}',
                            Icons.class_rounded,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            Spacing.h(12),

            // Contact info
            Row(
              children: [
                Icon(
                  Icons.phone_rounded,
                  size: 16.w,
                  color: AppColor.textSecondary,
                ),
                Spacing.w(6),
                Text(
                  teacher.contact ?? 'No contact',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                Spacing.w(16),
                Icon(
                  Icons.location_on_rounded,
                  size: 16.w,
                  color: AppColor.textSecondary,
                ),
                Spacing.w(6),
                Expanded(
                  child: Text(
                    teacher.nationality ?? 'Not specified',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String label, Color color) {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        label,
        style: MyTextTheme.smallBCB.copyWith(
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: 10.sp,
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 14.w, color: AppColor.textSecondary),
        Spacing.w(6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontSize: 10.sp,
                ),
              ),
              Text(
                value,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getRoleColor(String? role) {
    switch (role?.toLowerCase()) {
      case 'classteacher':
        return AppColor.primaryColor;
      case 'teacher':
        return AppColor.successColor;
      default:
        return AppColor.textSecondary;
    }
  }

  Color _getGenderColor(String? gender) {
    switch (gender?.toLowerCase()) {
      case 'male':
        return AppColor.infoColor;
      case 'female':
        return AppColor.warningColor;
      default:
        return AppColor.textSecondary;
    }
  }
}
