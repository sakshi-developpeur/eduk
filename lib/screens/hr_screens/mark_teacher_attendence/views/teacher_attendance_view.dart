import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/teacher_attendance_controller.dart';
import '../../../../data_modal/teacher_attendance_models.dart';
import '../widgets/teacher_attendance_card.dart';

class TeacherAttendanceView extends BasePage<MarkTeacherAttendanceController> {
  const TeacherAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Mark Teacher Attendance',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: const CircleBorder(),
            ),
            onPressed: () => controller.loadTeachers(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section
              _buildHeaderSection(),

              Spacing.h(20),

              // Date selection
              _buildDateSelectionSection(context),

              Spacing.h(20),

              // Summary card
              _buildSummarySection(),

              Spacing.h(20),

              // Search and filter section
              _buildSearchFilterSection(),

              Spacing.h(20),

              // Teachers list
              _buildTeachersList(),

              Spacing.h(100), // Extra space for bottom
            ],
          ),
        );
      }),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor.withOpacity(0.1),
            AppColor.primaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.school, color: AppColor.primaryColor, size: 28),
              Spacing.w(12),
              Expanded(
                child: Text(
                  'Teacher Attendance Management',
                  style: MyTextTheme.bold(20, AppColor.primaryColor),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
          Spacing.h(12),
          Text(
            'Mark attendance for all teachers. Select the appropriate status for each teacher and add remarks if needed.',
            style: MyTextTheme.normal(14, Colors.grey[700]!),
          ),
          Spacing.h(8),
          Container(
            padding: AppPaddings.symmetric(h: 12, v: 6),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.info_outline,
                  color: AppColor.primaryColor,
                  size: 16,
                ),
                Spacing.w(6),
                Text(
                  'Attendance marked for: ${controller.selectedDate.value}',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelectionSection(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Select Date', style: MyTextTheme.bold(16, Colors.black87)),
          Spacing.h(8),
          Container(
            padding: AppPaddings.symmetric(h: 8, v: 4),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: AppRadius.all(4),
              border: Border.all(color: Colors.orange.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange, size: 16),
                Spacing.w(4),
                Text(
                  'Only past dates and today are allowed',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: Colors.orange[700],
                  ),
                ),
              ],
            ),
          ),
          Spacing.h(12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => _selectDate(context),
                  child: Container(
                    padding: AppPaddings.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: AppRadius.all(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: AppColor.primaryColor,
                          size: 20,
                        ),
                        Spacing.w(12),
                        Text(
                          controller.selectedDate.value.isNotEmpty
                              ? controller.selectedDate.value
                              : 'Select Date',
                          style: MyTextTheme.normal(14, Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Spacing.w(8),
              IconButton(
                onPressed: () => _selectDate(context),
                icon: Icon(Icons.calendar_month, color: AppColor.primaryColor),
                style: IconButton.styleFrom(
                  backgroundColor: AppColor.primaryColor.withOpacity(0.1),
                  shape: const CircleBorder(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummarySection() {
    return Obx(() {
      final stats = controller.attendanceStats;
      return TeacherAttendanceSummaryCard(
        stats: stats,
        onMarkAllPresent: () => controller.selectAllAsPresent(),
        onMarkAllAbsent: () => controller.selectAllAsAbsent(),
        onClearAll: () => controller.clearAllSelections(),
      );
    });
  }

  Widget _buildSearchFilterSection() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Search & Filter', style: MyTextTheme.bold(16, Colors.black87)),
          Spacing.h(12),

          // Search field
          TextField(
            controller: controller.searchController,
            onChanged: (value) {
              controller.searchQuery.value = value;
            },
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.start,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search teachers by name...',
              hintStyle: MyTextTheme.normal(14, Colors.grey[500]!),
              prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
              suffixIcon: controller.searchQuery.value.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        controller.searchController.clear();
                        controller.searchQuery.value = '';
                      },
                      icon: Icon(Icons.clear, color: Colors.grey[500]),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.all(8),
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
              contentPadding: AppPaddings.symmetric(h: 16, v: 12),
            ),
          ),

          Spacing.h(12),

          // Status filter chips
          Obx(() {
            return Wrap(
              spacing: 8,
              children: [
                _buildFilterChip('All', 'all'),
                _buildFilterChip('Present', AttendanceStatus.present),
                _buildFilterChip('Absent', AttendanceStatus.absent),
                _buildFilterChip('Half Day', AttendanceStatus.halfDay),
                _buildFilterChip('Not Marked', AttendanceStatus.notMarked),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = controller.selectedStatusFilter.value == value;

    return GestureDetector(
      onTap: () => controller.selectedStatusFilter.value = value,
      child: Container(
        padding: AppPaddings.symmetric(h: 12, v: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primaryColor : Colors.grey[100],
          borderRadius: AppRadius.all(16),
          border: Border.all(
            color: isSelected ? AppColor.primaryColor : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: MyTextTheme.normal(
            12,
            isSelected ? Colors.white : Colors.grey[700]!,
          ),
        ),
      ),
    );
  }

  Widget _buildTeachersList() {
    return Obx(() {
      final filteredTeachers = controller.filteredTeachers;

      if (filteredTeachers.isEmpty) {
        return _buildEmptyState();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Teachers (${filteredTeachers.length})',
                style: MyTextTheme.bold(16, Colors.black87),
              ),
              if (controller.selectedStatusFilter.value != 'all')
                TextButton.icon(
                  onPressed: () =>
                      controller.selectedStatusFilter.value = 'all',
                  icon: const Icon(Icons.clear, size: 16),
                  label: const Text('Clear Filter'),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.grey[600],
                  ),
                ),
            ],
          ),
          Spacing.h(12),

          ...filteredTeachers.map((teacherWithAttendance) {
            return TeacherAttendanceCard(
              teacherWithAttendance: teacherWithAttendance,
              controller: controller,
            );
          }).toList(),

          Spacing.h(20),

          // Mark all button
          if (controller.filteredTeachers.any(
            (teacher) => teacher.selectedStatus != AttendanceStatus.notMarked,
          ))
            _buildMarkAllButton(),
        ],
      );
    });
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
          Spacing.h(16),
          Text(
            'No Teachers Found',
            style: MyTextTheme.bold(18, Colors.grey[600]!),
          ),
          Spacing.h(8),
          Text(
            controller.searchQuery.value.isNotEmpty
                ? 'No teachers match your search criteria'
                : 'No teachers available for attendance marking',
            style: MyTextTheme.normal(14, Colors.grey[500]!),
            textAlign: TextAlign.center,
          ),
          if (controller.searchQuery.value.isNotEmpty) ...[
            Spacing.h(16),
            TextButton.icon(
              onPressed: () {
                controller.searchController.clear();
                controller.searchQuery.value = '';
              },
              icon: const Icon(Icons.clear),
              label: const Text('Clear Search'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMarkAllButton() {
    return Obx(() {
      return Container(
        width: double.infinity,
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.primaryColor.withOpacity(0.1),
          borderRadius: AppRadius.all(12),
          border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text(
              'Mark Attendance for Selected Teachers',
              style: MyTextTheme.bold(16, AppColor.primaryColor),
              textAlign: TextAlign.center,
            ),
            Spacing.h(8),
            Text(
              '${controller.filteredTeachers.where((teacher) => teacher.selectedStatus != AttendanceStatus.notMarked).length} teachers marked',
              style: MyTextTheme.normal(12, Colors.grey[600]!),
              textAlign: TextAlign.center,
            ),
            Spacing.h(12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: controller.isMarkingAttendance.value
                    ? null
                    : () => controller.markAllTeachersAttendance(),
                icon: controller.isMarkingAttendance.value
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Icon(Icons.save, size: 20),
                label: Text(
                  controller.isMarkingAttendance.value
                      ? 'Marking Attendance...'
                      : 'Mark All Attendance',
                  style: MyTextTheme.bold(16, Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  foregroundColor: Colors.white,
                  padding: AppPaddings.symmetric(v: 12),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2020),
      lastDate: now, // Only allow past dates and today, no future dates
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final formattedDate =
          '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      controller.updateSelectedDate(formattedDate);
    }
  }
}
