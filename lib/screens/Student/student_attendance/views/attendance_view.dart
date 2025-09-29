import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/attendance_controller.dart';
import '../widgets/attendance_header.dart';
import '../widgets/attendance_calendar.dart';
import '../widgets/attendance_summary.dart';

class AttendanceView extends BasePage<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor.withOpacity(0.1),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColor.textPrimary,
            size: 20.sp,
          ),
        ),
        title: Text(
          'Student Attendance',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return LoadingWidget();
          }

          if (controller.attendanceList.isEmpty) {
            return NoDataFoundWidget();
          }

          return RefreshIndicator(
            onRefresh: () => controller.refreshAttendanceData(),
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Attendance Header
                  AttendanceHeader(
                    studentName: controller.getStudentName(),
                    attendanceRate: controller.getAttendanceRate(),
                  ),

                  // Main Content
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.surfaceColor,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.shadowColor,
                          blurRadius: 10.r,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20.w),
                      child: Column(
                        children: [
                          // Calendar Section
                          AttendanceCalendar(
                            monthName: controller.getCurrentMonthName(),
                            year: controller.getCurrentYear(),
                            calendarDays: controller.calendarDays,
                            onPreviousMonth: () => controller.previousMonth(),
                            onNextMonth: () => controller.nextMonth(),
                          ),

                          SizedBox(height: 24.h),

                          // Summary Section
                          AttendanceSummary(
                            presentDays: controller.getPresentDays(),
                            absentDays: controller.getAbsentDays(),
                            totalDays: controller.getTotalDays(),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 24.h),
                ],
              ),
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.back(),
        backgroundColor: AppColor.primaryColor,
        child: Icon(
          Icons.arrow_back_rounded,
          color: AppColor.surfaceColor,
          size: 24.sp,
        ),
        mini: true,
      ),
    );
  }
}
