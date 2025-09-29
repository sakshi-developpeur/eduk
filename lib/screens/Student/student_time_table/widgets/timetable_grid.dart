import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/timetable_models.dart';
import 'period_card.dart';

class TimetableGrid extends StatelessWidget {
  final List<TimetableEntry> entries;
  final String dayName;

  const TimetableGrid({
    super.key,
    required this.entries,
    required this.dayName,
  });

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Day title
        Text(
          dayName,
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),

        // Timetable entries
        ...entries
            .map(
              (entry) => Padding(
                padding: AppMargin.only(bottom: 12),
                child: PeriodCard(
                  entry: entry,
                  isCurrentPeriod: _isCurrentPeriod(entry),
                  isCompleted: _isCompleted(entry),
                ),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(32),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        border: Border.all(color: AppColor.borderColor, width: 1),
      ),
      child: Column(
        children: [
          Icon(
            Icons.event_busy_rounded,
            color: AppColor.textTertiary,
            size: 48.w,
          ),
          Spacing.h(16),
          Text(
            'No classes scheduled',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Enjoy your free time!',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  bool _isCurrentPeriod(TimetableEntry entry) {
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return currentTime.compareTo(entry.startTime) >= 0 &&
        currentTime.compareTo(entry.endTime) <= 0;
  }

  bool _isCompleted(TimetableEntry entry) {
    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return currentTime.compareTo(entry.endTime) > 0;
  }
}
