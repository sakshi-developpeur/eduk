import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';

class TeacherDetailsHeader extends StatelessWidget {
  final TeacherModel teacher;
  final String fullName;
  final String contactInfo;
  final String classSection;

  const TeacherDetailsHeader({
    super.key,
    required this.teacher,
    required this.fullName,
    required this.contactInfo,
    required this.classSection,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar and Basic Info
          Row(
            children: [
              // Avatar
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.surfaceColor.withOpacity(0.2),
                  border: Border.all(
                    color: AppColor.surfaceColor.withOpacity(0.3),
                    width: 2.w,
                  ),
                ),
                child: Icon(
                  Icons.person_rounded,
                  size: 40.sp,
                  color: AppColor.surfaceColor,
                ),
              ),

              Spacing.w(16),

              // Name and Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fullName,
                      style: MyTextTheme.bold(20, AppColor.surfaceColor)
                          .copyWith(
                            color: AppColor.surfaceColor,
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Spacing.h(4),
                    Text(
                      teacher.teacherCode ?? 'No Code',
                      style: MyTextTheme.normal(14, AppColor.surfaceColor)
                          .copyWith(
                            color: AppColor.surfaceColor.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    Spacing.h(8),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        classSection,
                        style: MyTextTheme.normal(12, AppColor.surfaceColor)
                            .copyWith(
                              color: AppColor.surfaceColor,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Contact Information
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColor.surfaceColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.contact_phone_rounded,
                  size: 18.sp,
                  color: AppColor.surfaceColor.withOpacity(0.9),
                ),
                Spacing.w(8),
                Expanded(
                  child: Text(
                    contactInfo,
                    style: MyTextTheme.normal(
                      14,
                      AppColor.surfaceColor,
                    ).copyWith(color: AppColor.surfaceColor.withOpacity(0.9)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          Spacing.h(12),

          // Status and Role
          Row(
            children: [
              // Active Status
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: (teacher.active ?? false)
                      ? AppColor.successColor.withOpacity(0.2)
                      : AppColor.errorColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: (teacher.active ?? false)
                        ? AppColor.successColor
                        : AppColor.errorColor,
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      (teacher.active ?? false)
                          ? Icons.check_circle_rounded
                          : Icons.cancel_rounded,
                      size: 14.sp,
                      color: (teacher.active ?? false)
                          ? AppColor.successColor
                          : AppColor.errorColor,
                    ),
                    Spacing.w(4),
                    Text(
                      (teacher.active ?? false) ? 'Active' : 'Inactive',
                      style: MyTextTheme.normal(12, AppColor.surfaceColor)
                          .copyWith(
                            color: (teacher.active ?? false)
                                ? AppColor.successColor
                                : AppColor.errorColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),

              Spacing.w(12),

              // Role
              if (teacher.roles != null && teacher.roles!.isNotEmpty)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.surfaceColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    teacher.roles!.first,
                    style: MyTextTheme.normal(12, AppColor.surfaceColor)
                        .copyWith(
                          color: AppColor.surfaceColor,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
