import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class TimetableHeader extends StatelessWidget {
  final String studentName;
  final String classInfo;

  const TimetableHeader({
    super.key,
    required this.studentName,
    required this.classInfo,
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
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button and title
          Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 20.w,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Timetable',
                      style: MyTextTheme.veryLargeBCB.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Your daily schedule',
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(12),
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  color: Colors.white,
                  size: 24.w,
                ),
              ),
            ],
          ),

          Spacing.h(20),

          // Student info
          Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: AppRadius.all(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 20.w,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentName.isNotEmpty ? studentName : 'Student Name',
                        style: MyTextTheme.largeBCB.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Spacing.h(4),
                      Text(
                        classInfo.isNotEmpty ? classInfo : 'Class - Section',
                        style: MyTextTheme.mediumBCN.copyWith(
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: AppPaddings.symmetric(h: 12, v: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(20),
                  ),
                  child: Text(
                    'Student',
                    style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
