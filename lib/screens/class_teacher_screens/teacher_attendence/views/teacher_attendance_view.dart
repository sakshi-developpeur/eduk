import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/teacher_attendance_controller.dart';

class TeacherAttendanceView extends GetView<TeacherAttendanceController> {
  const TeacherAttendanceView({super.key});

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: controller.selectedDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      controller.selectedDate.value = picked;
      await controller.searchAttendanceForDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColor.primaryColor,
        title: Obx(
          () => Column(
            children: [
              Text(
                'Attendance',
                style: MyTextTheme.veryLarge20.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${controller.selectedDate.value.year}-${controller.selectedDate.value.month.toString().padLeft(2, '0')}-${controller.selectedDate.value.day.toString().padLeft(2, '0')}',
                style: MyTextTheme.smallBCN.copyWith(
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: AppPaddings.only(right: 16),
            child: Material(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(12),
              child: InkWell(
                borderRadius: AppRadius.all(12),
                onTap: () => _pickDate(context),
                child: Container(
                  padding: AppPaddings.all(12),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    color: AppColor.primaryColor,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.grey[300]!,
                  Colors.transparent,
                  Colors.grey[300]!,
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return LoadingWidget();
          }

          if (controller.students.isEmpty) {
            return NoDataFoundWidget();
          }

          return Column(
            children: [
              // Stats Header
              Container(
                margin: AppPaddings.all(16),
                padding: AppPaddings.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColor.primaryColor.withOpacity(0.8),
                      AppColor.primaryColor,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: AppRadius.all(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.presentColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        'Total',
                        controller.students.length.toString(),
                        Icons.people_rounded,
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.white.withOpacity(0.3),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        'Present',
                        controller.students
                            .where(
                              (s) => s.status.value == AttendanceStatus.present,
                            )
                            .length
                            .toString(),
                        Icons.check_circle_rounded,
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40,
                      color: Colors.white.withOpacity(0.3),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        'Absent',
                        controller.students
                            .where(
                              (s) => s.status.value == AttendanceStatus.absent,
                            )
                            .length
                            .toString(),
                        Icons.cancel_rounded,
                      ),
                    ),
                  ],
                ),
              ),

              // Students List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await controller.loadStudents();
                    await controller.searchAttendanceForDate(
                      controller.selectedDate.value,
                    );
                  },
                  color: AppColor.presentColor,
                  child: ListView.builder(
                    padding: AppPaddings.symmetric(h: 16),
                    itemCount: controller.students.length,
                    itemBuilder: (ctx, idx) {
                      final s = controller.students[idx];
                      return Container(
                        margin: AppPaddings.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: AppRadius.all(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: AppPaddings.all(20),
                          child: Row(
                            children: [
                              // Student Avatar and Status
                              Column(
                                children: [
                                  Obx(() {
                                    final status = s.status.value;
                                    Color bg;
                                    IconData icon;
                                    switch (status) {
                                      case AttendanceStatus.present:
                                        bg = AppColor.presentColor;
                                        icon = Icons.check_rounded;
                                        break;
                                      case AttendanceStatus.absent:
                                        bg = AppColor.absentColor;
                                        icon = Icons.close_rounded;
                                        break;
                                      default:
                                        bg = Colors.grey[300]!;
                                        icon = Icons.help_outline_rounded;
                                    }

                                    return Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        gradient:
                                            status != AttendanceStatus.notMarked
                                            ? LinearGradient(
                                                colors: [
                                                  bg.withOpacity(0.8),
                                                  bg,
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              )
                                            : null,
                                        color:
                                            status == AttendanceStatus.notMarked
                                            ? bg
                                            : null,
                                        shape: BoxShape.circle,
                                        boxShadow:
                                            status != AttendanceStatus.notMarked
                                            ? [
                                                BoxShadow(
                                                  color: bg.withOpacity(0.3),
                                                  blurRadius: 8,
                                                  offset: Offset(0, 2),
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: Icon(
                                        icon,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    );
                                  }),
                                  Spacing.h(8),
                                  Container(
                                    padding: AppPaddings.symmetric(h: 8, v: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[100],
                                      borderRadius: AppRadius.all(8),
                                    ),
                                    child: Text(
                                      '${s.rollNo}',
                                      style: MyTextTheme.smallBCB.copyWith(
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              Spacing.w(16),

                              // Student Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.studentName,
                                      style: MyTextTheme.largeWCB.copyWith(
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Spacing.h(4),
                                    Text(
                                      'ID: ${s.studentId}',
                                      style: MyTextTheme.mediumBCN.copyWith(
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    Spacing.h(12),
                                    // Action Buttons
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _buildActionButton(
                                            'Present',
                                            AppColor.presentColor,
                                            Icons.check_rounded,
                                            () => controller.markPresent(s),
                                            isSelected:
                                                s.status.value ==
                                                AttendanceStatus.present,
                                          ),
                                        ),
                                        Spacing.w(8),
                                        Expanded(
                                          child: _buildActionButton(
                                            'Absent',
                                            AppColor.absentColor,
                                            Icons.close_rounded,
                                            () => controller.markAbsent(s),
                                            isSelected:
                                                s.status.value ==
                                                AttendanceStatus.absent,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        }),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColor.primaryColor,
              AppColor.primaryColor.withOpacity(0.2),
            ],
          ),
          borderRadius: AppRadius.all(16),
          boxShadow: [
            BoxShadow(
              color: AppColor.presentColor.withOpacity(0.4),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () {
            if (controller.existingAttendanceEntries.isEmpty) {
              controller.markAttendance();
            } else {
              controller.saveAttendance();
            }
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          label: Text(
            'Save Attendance',
            style: MyTextTheme.mediumWCB.copyWith(color: Colors.white),
          ),
          icon: Icon(Icons.save_rounded),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        Spacing.h(8),
        Text(
          value,
          style: MyTextTheme.largeWCB.copyWith(
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: MyTextTheme.smallBCN.copyWith(
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    Color color,
    IconData icon,
    VoidCallback onPressed, {
    bool isSelected = false,
  }) {
    return Material(
      color: isSelected ? color : color.withOpacity(0.1),
      borderRadius: AppRadius.all(12),
      child: InkWell(
        borderRadius: AppRadius.all(12),
        onTap: onPressed,
        child: Container(
          padding: AppPaddings.symmetric(v: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isSelected ? Colors.white : color, size: 16),
              Spacing.w(6),
              Text(
                label,
                style: MyTextTheme.smallBCB.copyWith(
                  color: isSelected ? Colors.white : color,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
