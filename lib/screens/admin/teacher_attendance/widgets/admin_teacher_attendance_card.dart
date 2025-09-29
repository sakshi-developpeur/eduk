import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../../../data_modal/teacher_attendance_models.dart';
import '../controllers/admin_teacher_attendance_controller.dart';

class AdminTeacherAttendanceCard extends StatelessWidget {
  final TeacherWithAttendance teacherWithAttendance;
  final AdminTeacherAttendanceController controller;

  const AdminTeacherAttendanceCard({
    super.key,
    required this.teacherWithAttendance,
    required this.controller,
  });

  void _showAttendanceDetails(BuildContext context) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        child: Padding(
          padding: AppPaddings.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Attendance Details', style: MyTextTheme.largeBCB),
              Spacing.h(20),
              _detailRow('Teacher Name', teacherWithAttendance.teacher.displayName),
              _detailRow('Teacher Code', teacherWithAttendance.teacher.teacherCode ?? 'N/A'),
              _detailRow('Attendance Date', controller.formattedSelectedDate),
              _detailRow('Status', teacherWithAttendance.selectedStatus.toUpperCase()),
              _detailRow('Role', teacherWithAttendance.teacher.roleDisplay),
              if (teacherWithAttendance.teacher.className != null && teacherWithAttendance.teacher.className!.isNotEmpty)
                _detailRow('Class', teacherWithAttendance.teacher.className!),
              _detailRow('Remarks', teacherWithAttendance.remarks.isEmpty ? 'No remarks provided' : teacherWithAttendance.remarks),
              Spacing.h(20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Close'),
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
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: AppPaddings.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: MyTextTheme.smallBCB.copyWith(color: Colors.grey[600])),
          Spacing.h(4),
          Text(value, style: MyTextTheme.normal(14, Colors.black87)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final teacher = teacherWithAttendance.teacher;
    final selectedStatus = teacherWithAttendance.selectedStatus;
    final currentDate = controller.formattedSelectedDate;

    return Container(
      margin: AppPaddings.only(bottom: 12),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: _getStatusBorderColor(selectedStatus),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(selectedStatus).withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with teacher info and status
          Row(
            children: [
              // Teacher avatar
              _buildTeacherAvatar(teacher),
              Spacing.w(12),

              // Teacher details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teacher.displayName,
                      style: MyTextTheme.bold(16, Colors.black87),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Spacing.h(4),
                    Text(
                      teacher.roleDisplay,
                      style: MyTextTheme.normal(12, Colors.grey[600]!),
                    ),
                    if (teacher.className != null && teacher.className!.isNotEmpty) ...[
                      Spacing.h(2),
                      Text(
                        'Class: ${teacher.className}',
                        style: MyTextTheme.smallBCB.copyWith(
                          color: Colors.grey[500]!,
                        ),
                      ),
                    ],
                    Spacing.h(4),
                    // Date indicator
                    Row(
                      children: [
                        Container(
                          padding: AppPaddings.symmetric(h: 6, v: 2),
                          decoration: BoxDecoration(
                            color: AppColor.primaryColor.withOpacity(0.1),
                            borderRadius: AppRadius.all(4),
                            border: Border.all(
                              color: AppColor.primaryColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            currentDate,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: AppColor.primaryColor,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        Spacing.w(8),
                        Container(
                          padding: AppPaddings.symmetric(h: 6, v: 2),
                          decoration: BoxDecoration(
                            color: _getStatusColor(selectedStatus).withOpacity(0.1),
                            borderRadius: AppRadius.all(4),
                            border: Border.all(
                              color: _getStatusColor(selectedStatus).withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            selectedStatus.toUpperCase(),
                            style: MyTextTheme.smallBCB.copyWith(
                              color: _getStatusColor(selectedStatus),
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Status indicator and view button
              Row(
                children: [
                  AttendanceStatusIndicator(status: selectedStatus, size: 20),
                  Spacing.w(8),
                  InkWell(
                    onTap: () => _showAttendanceDetails(context),
                    child: Container(
                      padding: AppPaddings.all(8),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(8),
                        border: Border.all(
                          color: AppColor.primaryColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.visibility,
                        color: AppColor.primaryColor,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Remarks section (show if remarks exist)
          if (teacherWithAttendance.remarks.isNotEmpty) ...[
            Spacing.h(16),
            Container(
              width: double.infinity,
              padding: AppPaddings.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: AppRadius.all(8),
                border: Border.all(
                  color: Colors.grey[300]!,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Remarks',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: Colors.grey[700]!,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacing.h(4),
                  Text(
                    teacherWithAttendance.remarks,
                    style: MyTextTheme.normal(12, Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTeacherAvatar(TeacherModel teacher) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.all(25),
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          teacher.initials,
          style: MyTextTheme.bold(16, AppColor.primaryColor),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.halfDay:
        return Colors.orange;
      case AttendanceStatus.notMarked:
        return Colors.grey;
      default:
        return AppColor.primaryColor;
    }
  }

  Color _getStatusBorderColor(String status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green.withOpacity(0.3);
      case AttendanceStatus.absent:
        return Colors.red.withOpacity(0.3);
      case AttendanceStatus.halfDay:
        return Colors.orange.withOpacity(0.3);
      case AttendanceStatus.notMarked:
        return Colors.grey.withOpacity(0.3);
      default:
        return AppColor.primaryColor.withOpacity(0.3);
    }
  }
}

class AttendanceStatusIndicator extends StatelessWidget {
  final String status;
  final double size;

  const AttendanceStatusIndicator({
    super.key,
    required this.status,
    this.size = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _getStatusColor(status),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(status).withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Icon(
        _getStatusIcon(status),
        color: Colors.white,
        size: size * 0.6,
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case AttendanceStatus.present:
        return Colors.green;
      case AttendanceStatus.absent:
        return Colors.red;
      case AttendanceStatus.halfDay:
        return Colors.orange;
      case AttendanceStatus.notMarked:
        return Colors.grey;
      default:
        return AppColor.primaryColor;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case AttendanceStatus.present:
        return Icons.check;
      case AttendanceStatus.absent:
        return Icons.close;
      case AttendanceStatus.halfDay:
        return Icons.schedule;
      case AttendanceStatus.notMarked:
        return Icons.help_outline;
      default:
        return Icons.radio_button_unchecked;
    }
  }
}

