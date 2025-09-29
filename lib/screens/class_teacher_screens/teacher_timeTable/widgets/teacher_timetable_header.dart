import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class TeacherTimetableHeader extends StatelessWidget {
  final String teacherName;
  final Map<String, int> stats;

  const TeacherTimetableHeader({
    super.key,
    required this.teacherName,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: AppRadius.all(20),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row
          Row(
            children: [
              // Back Button
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(10),
                  ),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 22.w,
                  ),
                ),
              ),

              Spacing.w(16),

              // Title Section
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Timetable',
                      style: MyTextTheme.veryLargeBCB.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      'Welcome back, $teacherName',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),

              // Calendar Icon
              Container(
                padding: AppPaddings.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: AppRadius.all(12),
                ),
                child: Icon(
                  Icons.calendar_today_rounded,
                  color: Colors.white,
                  size: 24.w,
                ),
              ),
            ],
          ),

          Spacing.h(24),

          // Stats Row
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total Classes',
                  '${stats['totalClasses'] ?? 0}',
                  Icons.school_rounded,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildStatCard(
                  'Subjects',
                  '${stats['uniqueSubjects'] ?? 0}',
                  Icons.book_rounded,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildStatCard(
                  'Classes',
                  '${stats['uniqueClasses'] ?? 0}',
                  Icons.group_rounded,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: _buildStatCard(
                  'Days',
                  '${stats['workingDays'] ?? 0}',
                  Icons.today_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 20.w),
          Spacing.h(8),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacing.h(2),
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: Colors.white.withOpacity(0.9),
              fontSize: 10.sp,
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
