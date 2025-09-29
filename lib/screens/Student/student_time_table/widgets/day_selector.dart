import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/timetable_models.dart';

class DaySelector extends StatelessWidget {
  final List<TimetableDay> days;
  final int selectedIndex;
  final Function(int) onDaySelected;

  const DaySelector({
    super.key,
    required this.days,
    required this.selectedIndex,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(4),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(color: AppColor.borderColor, width: 1),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: days.asMap().entries.map((entry) {
            final index = entry.key;
            final day = entry.value;
            final isSelected = index == selectedIndex;

            return GestureDetector(
              onTap: () => onDaySelected(index),
              child: Container(
                margin: AppMargin.only(right: 4),
                padding: AppPaddings.symmetric(h: 16, v: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColor.primaryColor
                      : Colors.transparent,
                  borderRadius: AppRadius.all(8),
                ),
                child: Column(
                  children: [
                    Text(
                      _getDayAbbreviation(day.dayName),
                      style: MyTextTheme.smallBCB.copyWith(
                        color: isSelected
                            ? Colors.white
                            : AppColor.textSecondary,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      day.dayName,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: isSelected
                            ? Colors.white
                            : AppColor.textTertiary,
                      ),
                    ),
                    if (day.isToday) ...[
                      Spacing.h(4),
                      Container(
                        width: 6.w,
                        height: 6.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : AppColor.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  String _getDayAbbreviation(String dayName) {
    switch (dayName) {
      case 'Monday':
        return 'MON';
      case 'Tuesday':
        return 'TUE';
      case 'Wednesday':
        return 'WED';
      case 'Thursday':
        return 'THU';
      case 'Friday':
        return 'FRI';
      case 'Saturday':
        return 'SAT';
      case 'Sunday':
        return 'SUN';
      default:
        return dayName.substring(0, 3).toUpperCase();
    }
  }
}
