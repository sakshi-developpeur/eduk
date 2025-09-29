import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class ExamResultHeader extends StatelessWidget {
  final String studentName;
  final String classInfo;
  final double averagePercentage;
  final String overallGrade;

  const ExamResultHeader({
    Key? key,
    required this.studentName,
    required this.classInfo,
    required this.averagePercentage,
    required this.overallGrade,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 20.h),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24.r),
          bottomRight: Radius.circular(24.r),
        ),
      ),
      child: Column(
        children: [
          // Title and icon
          Row(
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Icon(
                  Icons.quiz_rounded,
                  size: 16.sp,
                  color: AppColor.surfaceColor,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                'Exam Results',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),

          // Student info
          Text(
            studentName,
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            classInfo,
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
          SizedBox(height: 16.h),

          // Performance summary
          Row(
            children: [
              // Average percentage
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColor.successColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColor.successColor.withOpacity(0.3),
                      width: 1.w,
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${averagePercentage.toStringAsFixed(1)}%',
                        style: MyTextTheme.largeBCB.copyWith(
                          color: AppColor.successColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Average',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.successColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              // Overall grade
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColor.primaryColor.withOpacity(0.3),
                      width: 1.w,
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.primaryColor,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          overallGrade,
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.surfaceColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Overall Grade',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: AppColor.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
