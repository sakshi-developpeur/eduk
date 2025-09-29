import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class SubjectTableHeader extends StatelessWidget {
  const SubjectTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.symmetric(h: 16, v: 12),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.only(topLeft: 12, topRight: 12),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Hide header on mobile since we're using card layout
          if (constraints.maxWidth < 600) {
            return Container(height: 0, width: double.infinity);
          }
          // Show header on desktop/tablet
          return _buildDesktopHeader();
        },
      ),
    );
  }

  Widget _buildDesktopHeader() {
    return Row(
      children: [
        // Subject
        SizedBox(
          width: 120.w,
          child: Text(
            'Subject',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 14.sp,
            ),
          ),
        ),

        Spacing.w(16),

        // Exam Date
        Expanded(
          flex: 2,
          child: Text(
            'Exam Date',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 14.sp,
            ),
          ),
        ),

        Spacing.w(12),

        // Start Time
        Expanded(
          flex: 1,
          child: Text(
            'Start Time',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 14.sp,
            ),
          ),
        ),

        Spacing.w(12),

        // End Time
        Expanded(
          flex: 1,
          child: Text(
            'End Time',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 14.sp,
            ),
          ),
        ),

        Spacing.w(12),

        // Duration
        Expanded(
          flex: 1,
          child: Text(
            'Duration',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontSize: 14.sp,
            ),
          ),
        ),
      ],
    );
  }
}
