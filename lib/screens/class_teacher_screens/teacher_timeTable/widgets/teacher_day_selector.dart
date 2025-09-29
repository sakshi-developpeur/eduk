import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class TeacherDaySelector extends StatelessWidget {
  final List<String> days;
  final int selectedIndex;
  final Function(int) onDaySelected;
  final Map<String, int> dayClassCounts;

  const TeacherDaySelector({
    super.key,
    required this.days,
    required this.selectedIndex,
    required this.onDaySelected,
    required this.dayClassCounts,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      padding: AppPaddings.symmetric(v: 8, h: 4),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: AppPaddings.symmetric(h: 8),
        child: Row(
          children: days.asMap().entries.map((entry) {
            final index = entry.key;
            final day = entry.value;
            final isSelected = index == selectedIndex;
            final isToday = _isToday(index);
            final classCount = dayClassCounts[day] ?? 0;

            return GestureDetector(
              onTap: () => onDaySelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: AppMargin.only(right: 8),
                padding: AppPaddings.symmetric(h: 16, v: 8),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? LinearGradient(
                          colors: [
                            AppColor.primaryColor,
                            AppColor.primaryColor.withOpacity(0.8),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        )
                      : null,
                  color: !isSelected
                      ? (isToday
                            ? AppColor.primaryColor.withOpacity(0.1)
                            : AppColor.backgroundColor)
                      : null,
                  borderRadius: AppRadius.all(12),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : (isToday
                              ? AppColor.primaryColor.withOpacity(0.3)
                              : AppColor.borderColor),
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColor.primaryColor.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Day Name
                    Text(
                      _getShortDayName(day),
                      style: MyTextTheme.smallBCB.copyWith(
                        color: isSelected
                            ? Colors.white
                            : (isToday
                                  ? AppColor.primaryColor
                                  : AppColor.textPrimary),
                        fontWeight: isSelected || isToday
                            ? FontWeight.bold
                            : FontWeight.w500,
                      ),
                    ),

                    Spacing.h(4),

                    // Class Count Badge
                    Container(
                      padding: AppPaddings.symmetric(h: 8, v: 2),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withOpacity(0.2)
                            : (classCount > 0
                                  ? AppColor.primaryColor.withOpacity(0.1)
                                  : AppColor.textSecondary.withOpacity(0.1)),
                        borderRadius: AppRadius.all(8),
                      ),
                      child: Text(
                        classCount > 0 ? '$classCount classes' : 'No class',
                        style: MyTextTheme.smallBCN.copyWith(
                          color: isSelected
                              ? Colors.white.withOpacity(0.9)
                              : (classCount > 0
                                    ? AppColor.primaryColor
                                    : AppColor.textSecondary),
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  String _getShortDayName(String day) {
    switch (day) {
      case 'Monday':
        return 'Mon';
      case 'Tuesday':
        return 'Tue';
      case 'Wednesday':
        return 'Wed';
      case 'Thursday':
        return 'Thu';
      case 'Friday':
        return 'Fri';
      case 'Saturday':
        return 'Sat';
      case 'Sunday':
        return 'Sun';
      default:
        return day.substring(0, 3);
    }
  }

  bool _isToday(int index) {
    final today = DateTime.now().weekday - 1; // Convert to 0-based index
    return index == today;
  }
}
