import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/data_modal/timetable_model.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/screens/management/timetable_management/controllers/timetable_management_controller.dart';
import 'package:venture_edu_pro/screens/management/timetable_management/widgets/add_period_dialog.dart';

class TimetableManagementView extends StatelessWidget {
  const TimetableManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TimetableManagementController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: MyAppbar(
          title: 'Timetable Management',
          action: [
            IconButton(
              onPressed: () => controller.loadInitialData(),
              icon: const Icon(Icons.refresh_rounded),
              color: AppColor.primaryColor,
            ),
          ],
        ),
        body: Obx(() {
          if (controller.isLoading) {
            return _buildLoadingState();
          }

          return RefreshIndicator(
            onRefresh: controller.loadInitialData,
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Header Section
                  _buildHeaderSection(controller),
                  
                  // Setup Class Section
                  _buildSetupClassSection(controller),
                  
                  // Weekly Schedule Section
                  _buildWeeklyScheduleSection(controller),
                  
                  // Bottom Spacing
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildHeaderSection(TimetableManagementController controller) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  color: Colors.white,
                  size: 28.w,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Timetable Management',
                      style: MyTextTheme.largeBCB.copyWith(
                        fontSize: 20.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Create and manage weekly schedules',
                      style: MyTextTheme.mediumBCN.copyWith(
                        fontSize: 14.sp,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  children: [
                    Text(
                      'Total Periods',
                      style: MyTextTheme.smallBCN.copyWith(
                        fontSize: 11.sp,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      controller.totalPeriods.toString(),
                      style: MyTextTheme.largeBCB.copyWith(
                        fontSize: 18.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSetupClassSection(TimetableManagementController controller) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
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
                Icons.school_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              SizedBox(width: 12.w),
              Text(
                'Select Class & Section',
                style: MyTextTheme.largeBCB.copyWith(
                  fontSize: 18.sp,
                  color: const Color(0xFF1E293B),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Class Dropdown
          _buildClassDropdown(controller),
          SizedBox(height: 16.h),
          
          // Section Dropdown
          _buildSectionDropdown(controller),
          
          if (controller.isClassSectionSelected) ...[
            SizedBox(height: 20.h),
            _buildTimetableStatusBanner(controller),
          ],
        ],
      ),
    );
  }

  Widget _buildClassDropdown(TimetableManagementController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<ClassModel>(
          value: controller.selectedClass.value,
          decoration: InputDecoration(
            hintText: 'Select class',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
          ),
          items: controller.classes.map((classModel) {
            return DropdownMenuItem<ClassModel>(
              value: classModel,
              child: Text(
                classModel.className,
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
            );
          }).toList(),
          onChanged: (ClassModel? classModel) => controller.selectClass(classModel),
        ),
      ],
    );
  }

  Widget _buildSectionDropdown(TimetableManagementController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Section',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<SectionModel>(
          value: controller.selectedSection.value,
          decoration: InputDecoration(
            hintText: 'Select section',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
          ),
          items: controller.sections.map((sectionModel) {
            return DropdownMenuItem<SectionModel>(
              value: sectionModel,
              child: Text(
                sectionModel.sectionName,
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
            );
          }).toList(),
          onChanged: (SectionModel? sectionModel) => controller.selectSection(sectionModel),
        ),
      ],
    );
  }

  Widget _buildTimetableStatusBanner(TimetableManagementController controller) {
    final isEditing = controller.currentTimetable.value != null;
    final className = controller.selectedClass.value?.className ?? '';
    final sectionName = controller.selectedSection.value?.sectionName ?? '';
    
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isEditing 
              ? [const Color(0xFFF59E0B), const Color(0xFFD97706)]
              : [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: (isEditing ? const Color(0xFFF59E0B) : AppColor.primaryColor).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                isEditing ? Icons.edit_rounded : Icons.add_rounded,
                color: Colors.white,
                size: 20.w,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$className - Section $sectionName',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 16.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      isEditing 
                          ? 'Editing existing timetable'
                          : 'Ready to create new timetable',
                      style: MyTextTheme.smallBCN.copyWith(
                        fontSize: 12.sp,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: controller.hasCachedEntries ? controller.saveOrUpdateTimetable : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: isEditing ? const Color(0xFFF59E0B) : AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                elevation: 0,
              ),
              child: Text(
                isEditing ? 'Update Timetable' : 'Save Timetable',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyScheduleSection(TimetableManagementController controller) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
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
                Icons.calendar_view_week_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  'Weekly Schedule',
                  style: MyTextTheme.largeBCB.copyWith(
                    fontSize: 18.sp,
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (controller.isClassSectionSelected)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                          ? [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)]
                          : [Colors.grey, Colors.grey.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                          ? () => _showAddPeriodDialog(controller)
                          : null,
                      borderRadius: BorderRadius.circular(8.r),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                                  ? Icons.add_rounded
                                  : Icons.hourglass_empty_rounded,
                              color: Colors.white,
                              size: 16.w,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                                  ? 'Add Period'
                                  : 'Loading...',
                              style: MyTextTheme.smallBCB.copyWith(
                                fontSize: 12.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 20.h),
          _buildDayTabs(controller),
          SizedBox(height: 20.h),
          _buildDaySchedule(controller),
          SizedBox(height: 20.h),
          _buildWeeklySummary(controller),
        ],
      ),
    );
  }

  Widget _buildDayTabs(TimetableManagementController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: controller.weekDays.map((day) {
            final isSelected = controller.selectedDay.value == day;
            final periodCount = controller.getPeriodsCountForDay(day);
            
            return Container(
              margin: EdgeInsets.all(4.w),
              child: GestureDetector(
                onTap: () => controller.selectedDay.value = day,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ] : null,
                  ),
                  child: Column(
                    children: [
                      Text(
                        day.substring(0, 3),
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 12.sp,
                          color: isSelected ? AppColor.primaryColor : const Color(0xFF64748B),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        periodCount.toString(),
                        style: MyTextTheme.largeBCB.copyWith(
                          fontSize: 16.sp,
                          color: isSelected ? AppColor.primaryColor : const Color(0xFF1E293B),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDaySchedule(TimetableManagementController controller) {
    final selectedDay = controller.selectedDay.value;
    final dayEntries = controller.getEntriesForDay(selectedDay);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$selectedDay Schedule',
          style: MyTextTheme.largeBCB.copyWith(
            fontSize: 16.sp,
            color: const Color(0xFF1E293B),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Manage periods for this day',
          style: MyTextTheme.mediumBCN.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF64748B),
          ),
        ),
        SizedBox(height: 16.h),
        if (dayEntries.isEmpty)
          _buildEmptyDayState(controller, selectedDay)
        else
          _buildDayEntries(controller, dayEntries),
      ],
    );
  }

  Widget _buildEmptyDayState(TimetableManagementController controller, String day) {
    return Container(
      padding: EdgeInsets.all(32.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Icon(
              Icons.schedule_rounded,
              color: AppColor.primaryColor,
              size: 30.w,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'No periods scheduled',
            style: MyTextTheme.mediumBCB.copyWith(
              fontSize: 16.sp,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Start building your $day schedule',
            style: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                    ? [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)]
                    : [Colors.grey, Colors.grey.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                    ? () => _showAddPeriodDialog(controller)
                    : null,
                borderRadius: BorderRadius.circular(8.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                            ? Icons.add_rounded
                            : Icons.hourglass_empty_rounded,
                        color: Colors.white,
                        size: 18.w,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        controller.periods.isNotEmpty && controller.subjects.isNotEmpty && controller.teachers.isNotEmpty
                            ? 'Add First Period'
                            : 'Loading Data...',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayEntries(TimetableManagementController controller, List<CachedTimetableEntry> entries) {
    return Column(
      children: entries.asMap().entries.map((entry) {
        final index = entry.key;
        final periodEntry = entry.value;
        return _buildPeriodCard(controller, periodEntry, index + 1);
      }).toList(),
    );
  }

  Widget _buildPeriodCard(TimetableManagementController controller, CachedTimetableEntry entry, int periodNumber) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    periodNumber.toString(),
                    style: MyTextTheme.mediumBCB.copyWith(
                      fontSize: 14.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.periodName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 16.sp,
                        color: const Color(0xFF1E293B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${entry.startTime} - ${entry.endTime}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 14.sp,
                        color: const Color(0xFF059669),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildPeriodActions(controller, entry),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: _buildInfoChip(
                  'Subject',
                  entry.subjectName,
                  Icons.book_rounded,
                  const Color(0xFF3B82F6),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _buildInfoChip(
                  'Teacher',
                  entry.teacherName,
                  Icons.person_rounded,
                  const Color(0xFF8B5CF6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String label, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16.w),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: MyTextTheme.smallBCN.copyWith(
                    fontSize: 10.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: MyTextTheme.smallBCB.copyWith(
                    fontSize: 12.sp,
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodActions(TimetableManagementController controller, CachedTimetableEntry entry) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PopupMenuButton<String>(
          icon: Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              color: const Color(0xFFF59E0B).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.swap_horiz_rounded,
              color: const Color(0xFFF59E0B),
              size: 16.w,
            ),
          ),
          onSelected: (day) => controller.movePeriodToDay(entry, day),
          itemBuilder: (context) => controller.weekDays
              .where((day) => day != entry.weekDay)
              .map((day) => PopupMenuItem<String>(
                    value: day,
                    child: Text('Move to $day'),
                  ))
              .toList(),
        ),
        SizedBox(width: 8.w),
        GestureDetector(
          onTap: () => controller.removeCachedEntry(entry),
          child: Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.delete_rounded,
              color: const Color(0xFFEF4444),
              size: 16.w,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklySummary(TimetableManagementController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weekly Summary',
          style: MyTextTheme.largeBCB.copyWith(
            fontSize: 16.sp,
            color: const Color(0xFF1E293B),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: controller.weekDays.map((day) {
              final periodCount = controller.getPeriodsCountForDay(day);
              final isSelected = controller.selectedDay.value == day;
              
              return Container(
                margin: EdgeInsets.only(right: 8.w),
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColor.primaryColor.withOpacity(0.1) : Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: isSelected ? AppColor.primaryColor : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      day.substring(0, 3),
                      style: MyTextTheme.smallBCB.copyWith(
                        fontSize: 12.sp,
                        color: isSelected ? AppColor.primaryColor : const Color(0xFF64748B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      periodCount.toString(),
                      style: MyTextTheme.largeBCB.copyWith(
                        fontSize: 18.sp,
                        color: isSelected ? AppColor.primaryColor : const Color(0xFF1E293B),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'periods',
                      style: MyTextTheme.smallBCN.copyWith(
                        fontSize: 10.sp,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void _showAddPeriodDialog(TimetableManagementController controller) {
    print('=== SHOWING ADD PERIOD DIALOG ===');
    print('Periods count: ${controller.periods.length}');
    print('Subjects count: ${controller.subjects.length}');
    print('Teachers count: ${controller.teachers.length}');
    print('Selected day: ${controller.selectedDay.value}');
    
    // Check if we have data available
    if (controller.periods.isEmpty || controller.subjects.isEmpty || controller.teachers.isEmpty) {
      print('ERROR: Missing data - cannot show dialog');
      Get.snackbar(
        'Error',
        'Please wait for data to load or refresh the page',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    
    print('All data available - showing dialog');
    
    try {
      Get.dialog(
        AddPeriodDialog(
          onSave: (period, subject, teacher) {
            print('=== SAVING PERIOD ===');
            print('Period ID: $period');
            print('Subject ID: $subject');
            print('Teacher ID: $teacher');
            
            final periodModel = controller.periods.firstWhere((p) => p.periodId == period);
            final subjectModel = controller.subjects.firstWhere((s) => s.subjectId == subject);
            final teacherModel = controller.teachers.firstWhere((t) => t.teacherId == teacher);
            
            final entry = CachedTimetableEntry(
              teacherId: teacherModel.teacherId ?? 0,
              teacherName: teacherModel.teacherName,
              subjectId: subjectModel.subjectId,
              subjectName: subjectModel.subjectName,
              periodId: periodModel.periodId,
              periodName: periodModel.periodName,
              startTime: periodModel.startTime,
              endTime: periodModel.endTime,
              weekDay: controller.selectedDay.value,
            );
            
            print('Created entry: ${entry.toJson()}');
            controller.addCachedEntry(entry);
            print('Entry added to cache');
          },
          periods: controller.periods,
          subjects: controller.subjects,
          teachers: controller.teachers,
          selectedDay: controller.selectedDay.value,
        ),
        barrierDismissible: true,
      );
      print('Dialog shown successfully');
    } catch (e) {
      print('ERROR showing dialog: $e');
      Get.snackbar(
        'Error',
        'Failed to show dialog: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
