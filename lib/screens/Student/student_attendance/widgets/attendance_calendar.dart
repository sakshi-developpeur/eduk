import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/attendance_models.dart';

class AttendanceCalendar extends StatelessWidget {
  final String monthName;
  final int year;
  final List<CalendarDay> calendarDays;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  const AttendanceCalendar({
    Key? key,
    required this.monthName,
    required this.year,
    required this.calendarDays,
    required this.onPreviousMonth,
    required this.onNextMonth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Month Navigation
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: onPreviousMonth,
              icon: Icon(
                Icons.chevron_left_rounded,
                color: AppColor.primaryColor,
                size: 24.sp,
              ),
            ),
            Text(
              '$monthName $year',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: onNextMonth,
              icon: Icon(
                Icons.chevron_right_rounded,
                color: AppColor.primaryColor,
                size: 24.sp,
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Days of week header
        Row(
          children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
              .map(
                (day) => Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),

        SizedBox(height: 8.h),

        // Calendar grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1.0,
            crossAxisSpacing: 4.w,
            mainAxisSpacing: 4.h,
          ),
          itemCount: calendarDays.length,
          itemBuilder: (context, index) {
            final day = calendarDays[index];
            return _buildCalendarDay(day);
          },
        ),
      ],
    );
  }

  Widget _buildCalendarDay(CalendarDay day) {
    if (day.day == 0) {
      return const SizedBox.shrink();
    }

    Color backgroundColor = AppColor.backgroundColor;
    Color textColor = AppColor.textSecondary;
    Widget? icon;

    if (day.isPresent) {
      backgroundColor = AppColor.successColor;
      textColor = AppColor.surfaceColor;
      icon = Icon(
        Icons.check_rounded,
        color: AppColor.surfaceColor,
        size: 12.sp,
      );
    } else if (day.isAbsent) {
      backgroundColor = AppColor.errorColor;
      textColor = AppColor.surfaceColor;
      icon = Icon(
        Icons.close_rounded,
        color: AppColor.surfaceColor,
        size: 12.sp,
      );
    } else if (day.isToday) {
      backgroundColor = AppColor.primaryColor.withOpacity(0.1);
      textColor = AppColor.primaryColor;
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
        border: day.isToday
            ? Border.all(color: AppColor.primaryColor, width: 1.w)
            : null,
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              day.day.toString(),
              style: MyTextTheme.smallBCB.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (icon != null) Positioned(top: 2.h, right: 2.w, child: icon),
        ],
      ),
    );
  }
}
