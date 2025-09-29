import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/base/baseController.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/timetable_controller.dart';
import '../widgets/timetable_header.dart';
import '../widgets/day_selector.dart';
import '../widgets/timetable_grid.dart';

class TimetableView extends BasePage<TimetableController> {
  const TimetableView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return const Center(child: LoadingWidget());
          }

          return RefreshIndicator(
            onRefresh: controller.refreshTimetable,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppPaddings.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with student info
                  TimetableHeader(
                    studentName: controller.studentName,
                    classInfo: controller.studentClassInfo,
                  ),

                  Spacing.h(24),

                  // Day selector
                  DaySelector(
                    days: controller.timetableDays,
                    selectedIndex: controller.selectedDayIndex.value,
                    onDaySelected: controller.selectDay,
                  ),

                  Spacing.h(24),

                  // Timetable grid
                  TimetableGrid(
                    entries: controller.currentDayEntries,
                    dayName: controller.currentDayName,
                  ),

                  Spacing.h(24),

                  // Legend
                  _buildLegend(),

                  Spacing.h(24),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(color: AppColor.borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Legend',
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          Row(
            children: [
              _buildLegendItem(
                'Current Period',
                AppColor.primaryColor,
                Icons.play_circle_filled_rounded,
              ),
              Spacing.w(16),
              _buildLegendItem(
                'Completed',
                AppColor.successColor,
                Icons.check_circle_rounded,
              ),
              Spacing.w(16),
              _buildLegendItem(
                'Upcoming',
                AppColor.infoColor,
                Icons.schedule_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 16.w),
        Spacing.w(4),
        Text(
          label,
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }
}
