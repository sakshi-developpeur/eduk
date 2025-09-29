import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/base/baseController.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/teacher_timetable_controller.dart';
import '../widgets/teacher_timetable_header.dart';
import '../widgets/teacher_day_selector.dart';
import '../widgets/current_period_widget.dart';
import '../widgets/teacher_period_card.dart';
import '../widgets/timetable_empty_state.dart';

class TeacherTimetableView extends BasePage<TeacherTimetableController> {
  const TeacherTimetableView({super.key});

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
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppPaddings.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with stats
                  TeacherTimetableHeader(
                    teacherName: controller.teacherName,
                    stats: controller.timetableStats,
                  ),

                  Spacing.h(20),

                  // Current Period Status
                  Obx(() {
                    final currentPeriod = controller.currentPeriod;
                    final nextPeriod = controller.nextPeriod;

                    return CurrentPeriodWidget(
                      currentPeriod: currentPeriod,
                      nextPeriod: nextPeriod,
                    );
                  }),

                  Spacing.h(20),

                  // Day Selector
                  Obx(() {
                    final dayClassCounts = <String, int>{};
                    for (final day in controller.weekDays) {
                      dayClassCounts[day] = controller.getClassCountForDay(day);
                    }

                    return TeacherDaySelector(
                      days: controller.weekDays,
                      selectedIndex: controller.selectedDayIndex.value,
                      onDaySelected: controller.selectDay,
                      dayClassCounts: dayClassCounts,
                    );
                  }),

                  Spacing.h(20),

                  // Selected Day Schedule
                  Obx(() {
                    final selectedDay = controller.selectedDay.value;
                    final schedule = controller.selectedDaySchedule;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Day Title
                        Row(
                          children: [
                            Icon(
                              Icons.today_rounded,
                              color: AppColor.primaryColor,
                              size: 24.w,
                            ),
                            Spacing.w(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    selectedDay,
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    '${schedule.length} class${schedule.length != 1 ? 'es' : ''} scheduled',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Sort Toggle Button
                            IconButton(
                              onPressed: () {
                                // Add sort functionality if needed
                              },
                              icon: Icon(
                                Icons.sort_rounded,
                                color: AppColor.primaryColor,
                              ),
                            ),
                          ],
                        ),

                        Spacing.h(16),

                        // Schedule List
                        if (schedule.isEmpty)
                          TimetableEmptyState(
                            dayName: selectedDay,
                            onRefresh: controller.refreshTimetable,
                          )
                        else
                          ...controller
                              .getSortedSchedule(schedule)
                              .map(
                                (entry) => TeacherPeriodCard(
                                  entry: entry,
                                  isCurrentPeriod: _isCurrentPeriod(
                                    entry,
                                    selectedDay,
                                  ),
                                  isCompleted: _isCompleted(entry, selectedDay),
                                  onTap: () => _showPeriodDetails(entry),
                                ),
                              ),
                      ],
                    );
                  }),

                  Spacing.h(20),

                  // Weekly Overview (Optional Section)
                  _buildWeeklyOverview(),

                  // Bottom padding for better scroll experience
                  Spacing.h(40),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildWeeklyOverview() {
    return Obx(() {
      if (controller.weeklyTimetable.value == null) return const SizedBox();

      return Container(
        padding: AppPaddings.all(20),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.analytics_rounded,
                  color: AppColor.primaryColor,
                  size: 24.w,
                ),
                Spacing.w(12),
                Text(
                  'Weekly Overview',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
              ],
            ),

            Spacing.h(16),

            // Quick stats row
            Row(
              children: [
                Expanded(
                  child: _buildQuickStat(
                    'Total Classes',
                    '${controller.timetableStats['totalClasses'] ?? 0}',
                    Icons.school_rounded,
                    AppColor.primaryColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildQuickStat(
                    'Subjects',
                    '${controller.timetableStats['uniqueSubjects'] ?? 0}',
                    Icons.book_rounded,
                    AppColor.infoColor,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildQuickStat(
                    'Classes',
                    '${controller.timetableStats['uniqueClasses'] ?? 0}',
                    Icons.group_rounded,
                    AppColor.successColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildQuickStat(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.w),
          Spacing.h(8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 11.sp, color: AppColor.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  bool _isCurrentPeriod(entry, selectedDay) {
    // Check if this is today and the current time falls within this period
    final today = controller.weekDays[DateTime.now().weekday - 1];
    if (selectedDay != today) return false;

    return entry.isCurrentPeriod;
  }

  bool _isCompleted(entry, selectedDay) {
    // Check if this period has already passed today
    final today = controller.weekDays[DateTime.now().weekday - 1];
    if (selectedDay != today) return false;

    if (!entry.hasValidTime) return false;

    final now = DateTime.now();
    final currentTime =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';

    return entry.endTime != null && currentTime.compareTo(entry.endTime) > 0;
  }

  void _showPeriodDetails(entry) {
    // Show period details in a bottom sheet or dialog
    Get.bottomSheet(
      Container(
        padding: AppPaddings.all(20),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColor.borderColor,
                  borderRadius: AppRadius.all(2),
                ),
              ),
            ),

            Spacing.h(20),

            Text(
              entry.subjectName,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColor.textPrimary,
              ),
            ),

            Spacing.h(16),

            _buildDetailRow('Class', entry.classSection, Icons.group_rounded),
            _buildDetailRow('Time', entry.timeRange, Icons.schedule_rounded),
            _buildDetailRow('Period', entry.periodInfo, Icons.class_rounded),
            if (entry.streamName != null)
              _buildDetailRow(
                'Stream',
                entry.streamName!,
                Icons.location_on_rounded,
              ),

            Spacing.h(20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: AppPaddings.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppColor.primaryColor, size: 20.w),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColor.textSecondary,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textPrimary,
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
