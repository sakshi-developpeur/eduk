import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/value/dimension.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../data_modal/teacher_salary_models.dart';

class TeacherSalaryCard extends StatelessWidget {
  final TeacherSalaryModel teacher;
  final VoidCallback? onTap;

  const TeacherSalaryCard({Key? key, required this.teacher, this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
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
                        teacher.firstName.isNotEmpty
                            ? teacher.firstName[0].toUpperCase()
                            : 'T',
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
                            teacher.fullName,
                            style: MyTextTheme.largeBCB.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(2),
                          Text(
                            teacher.teacherCode,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.textSecondary,
                            ),
                          ),
                          if (teacher.isClassTeacher)
                            Container(
                              margin: AppMargin.only(top: 4),
                              padding: AppPaddings.symmetric(h: 6, v: 2),
                              decoration: BoxDecoration(
                                color: AppColor.primaryColor.withOpacity(0.1),
                                borderRadius: AppRadius.all(8),
                              ),
                              child: Text(
                                'Class Teacher',
                                style: MyTextTheme.smallBCB.copyWith(
                                  color: AppColor.primaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Status indicator
                    Container(
                      padding: AppPaddings.symmetric(h: 8, v: 4),
                      decoration: BoxDecoration(
                        color: teacher.isActive
                            ? AppColor.successColor.withOpacity(0.1)
                            : AppColor.errorColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(12),
                      ),
                      child: Text(
                        teacher.isActive ? 'Active' : 'Inactive',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: teacher.isActive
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

                // Subject and class info
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.subject,
                        'Subject',
                        teacher.majorSubject,
                        AppColor.primaryColor,
                      ),
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.school,
                        'Class',
                        teacher.classSectionDisplay,
                        AppColor.secondaryColor,
                      ),
                    ),
                  ],
                ),

                Spacing.h(12),

                // Salary information
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: AppColor.backgroundColor,
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildSalaryItem(
                          'Basic Salary',
                          '₹${_formatCurrency(teacher.basicSalary)}',
                          AppColor.primaryColor,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 30.h,
                        color: AppColor.textSecondary.withOpacity(0.3),
                      ),
                      Expanded(
                        child: _buildSalaryItem(
                          'Allowance',
                          '₹${_formatCurrency(teacher.allowance)}',
                          AppColor.secondaryColor,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 30.h,
                        color: AppColor.textSecondary.withOpacity(0.3),
                      ),
                      Expanded(
                        child: _buildSalaryItem(
                          'Total',
                          '₹${_formatCurrency(teacher.totalSalary)}',
                          AppColor.successColor,
                          isTotal: true,
                        ),
                      ),
                    ],
                  ),
                ),

                Spacing.h(8),

                // Additional info
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.work,
                        'Experience',
                        teacher.experienceDisplay,
                        AppColor.textSecondary,
                      ),
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.account_balance,
                        'Bank',
                        teacher.bankName,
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
              ),
              Text(
                value,
                style: MyTextTheme.smallBCB.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 11.sp,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSalaryItem(
    String label,
    String value,
    Color color, {
    bool isTotal = false,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textSecondary,
            fontSize: 10.sp,
          ),
        ),
        Spacing.h(2),
        Text(
          value,
          style: MyTextTheme.mediumBCB.copyWith(
            color: color,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            fontSize: isTotal ? 13.sp : 12.sp,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(double amount) {
    if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)}L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return amount.toStringAsFixed(0);
    }
  }
}
