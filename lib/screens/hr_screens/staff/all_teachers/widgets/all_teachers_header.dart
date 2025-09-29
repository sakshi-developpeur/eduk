import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';

class AllTeachersHeader extends StatelessWidget {
  final Map<String, dynamic> statistics;
  final int totalCount;
  final int filteredCount;

  const AllTeachersHeader({
    super.key,
    required this.statistics,
    required this.totalCount,
    required this.filteredCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and count
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Teachers Overview',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.surfaceColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      filteredCount == totalCount
                          ? '$totalCount Total Teachers'
                          : '$filteredCount of $totalCount Teachers',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.surfaceColor.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 12, v: 8),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.school_rounded,
                  color: AppColor.surfaceColor,
                  size: 24.w,
                ),
              ),
            ],
          ),

          Spacing.h(20),

          // Statistics grid
          Row(
            children: [
              // Total Teachers
              Expanded(
                child: _buildStatCard(
                  'Total',
                  '${statistics['total'] ?? 0}',
                  Icons.people_rounded,
                  AppColor.surfaceColor,
                ),
              ),
              Spacing.w(12),
              // Active Teachers
              Expanded(
                child: _buildStatCard(
                  'Active',
                  '${statistics['active'] ?? 0}',
                  Icons.check_circle_rounded,
                  AppColor.successColor,
                ),
              ),
            ],
          ),

          Spacing.h(12),

          Row(
            children: [
              // Male Teachers
              Expanded(
                child: _buildStatCard(
                  'Male',
                  '${statistics['male'] ?? 0}',
                  Icons.male_rounded,
                  AppColor.infoColor,
                ),
              ),
              Spacing.w(12),
              // Female Teachers
              Expanded(
                child: _buildStatCard(
                  'Female',
                  '${statistics['female'] ?? 0}',
                  Icons.female_rounded,
                  AppColor.warningColor,
                ),
              ),
            ],
          ),

          Spacing.h(12),

          Row(
            children: [
              // Class Teachers
              Expanded(
                child: _buildStatCard(
                  'Class Teachers',
                  '${statistics['classTeachers'] ?? 0}',
                  Icons.class_rounded,
                  AppColor.primaryLight,
                ),
              ),
              Spacing.w(12),
              // Regular Teachers
              Expanded(
                child: _buildStatCard(
                  'Regular',
                  '${statistics['regularTeachers'] ?? 0}',
                  Icons.person_rounded,
                  AppColor.textSecondary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Salary information
          Container(
            padding: AppPaddings.all(12),
            decoration: BoxDecoration(
              color: AppColor.surfaceColor.withOpacity(0.1),
              borderRadius: AppRadius.all(8),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.currency_rupee_rounded,
                  color: AppColor.surfaceColor,
                  size: 20.w,
                ),
                Spacing.w(8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Average Salary',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.surfaceColor.withOpacity(0.8),
                        ),
                      ),
                      Text(
                        '₹${(statistics['averageSalary'] ?? 0).toStringAsFixed(0)}',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.surfaceColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Total: ₹${(statistics['totalSalary'] ?? 0).toStringAsFixed(0)}',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.surfaceColor.withOpacity(0.9),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor.withOpacity(0.15),
        borderRadius: AppRadius.all(8),
        border: Border.all(
          color: AppColor.surfaceColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.w),
          Spacing.h(6),
          Text(
            value,
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.surfaceColor,
              fontWeight: FontWeight.w700,
              fontSize: 18.sp,
            ),
          ),
          Spacing.h(2),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.surfaceColor.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
