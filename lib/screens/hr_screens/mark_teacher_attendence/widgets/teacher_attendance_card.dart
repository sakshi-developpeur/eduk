import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/core/role/role_manager.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';
import '../../../../data_modal/teacher_attendance_models.dart';
import '../controllers/teacher_attendance_controller.dart';
import 'attendance_status_dropdown.dart';

class TeacherAttendanceCard extends StatelessWidget {
  final TeacherWithAttendance teacherWithAttendance;
  final MarkTeacherAttendanceController controller;

  const TeacherAttendanceCard({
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
              _detailRow('Attendance Date', controller.formattedSelectedDate),
              _detailRow('Status', teacherWithAttendance.selectedStatus.toUpperCase()),
              _detailRow('Active', 'Yes'),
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
    final isAdmin = controller.isAdminRole.value;
    final currentRole = RoleManager.getCurrentRole();
    final canMarkAttendance = isAdmin || currentRole == UserRole.HR;
    
    // Debug print
    print('Teacher Attendance Card - isAdmin: $isAdmin, currentRole: $currentRole, canMarkAttendance: $canMarkAttendance');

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
                    if (teacher.className != null &&
                        teacher.className!.isNotEmpty) ...[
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
                  if (isAdmin) ...[
                    Spacing.w(4),
                    InkWell(
                      onTap: () => _showAttendanceDetails(context),
                      child: Icon(
                        Icons.visibility,
                        color: Colors.indigo,
                        size: 24,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),

          if (canMarkAttendance) ...[
            Spacing.h(16),

            // Attendance status dropdown
            AttendanceStatusDropdown(
              selectedStatus: selectedStatus,
              onChanged: (status) {
                controller.updateTeacherAttendanceStatus(
                  teacher.teacherId!,
                  status,
                );
              },
              hintText: 'Select Attendance Status',
            ),
          ],

          // Remarks section (show only if can mark attendance and status is not "not_marked")
          if (canMarkAttendance && selectedStatus != AttendanceStatus.notMarked) ...[
            Spacing.h(12),
            _buildRemarksSection(teacher.teacherId!),
          ],

          // Action buttons (show only if can mark attendance and status is not "not_marked")
          if (canMarkAttendance && selectedStatus != AttendanceStatus.notMarked) ...[
            Spacing.h(12),
            _buildActionButtons(teacher.teacherId!),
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

  Widget _buildRemarksSection(int teacherId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Remarks (Optional)',
          style: MyTextTheme.mediumBCB.copyWith(color: Colors.grey[700]!),
        ),
        Spacing.h(8),
        TextFormField(
          key: ValueKey('remarks_$teacherId'),
          initialValue: teacherWithAttendance.remarks,
          onChanged: (value) {
            controller.updateTeacherAttendanceRemarks(teacherId, value);
          },
          maxLines: 2,
          minLines: 1,
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.start,
          textAlignVertical: TextAlignVertical.top,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(
            hintText: 'Add remarks...',
            hintStyle: MyTextTheme.normal(12, Colors.grey[500]!),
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
            contentPadding: AppPaddings.all(12),
            isDense: true,
          ),
          style: MyTextTheme.normal(12, Colors.black87),
        ),
      ],
    );
  }

  Widget _buildActionButtons(int teacherId) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => controller.markSingleTeacherAttendance(teacherId),
            icon: Obx(() {
              return controller.isMarkingAttendance.value
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getStatusColor(teacherWithAttendance.selectedStatus),
                        ),
                      ),
                    )
                  : Icon(
                      Icons.save,
                      size: 16,
                      color: _getStatusColor(
                        teacherWithAttendance.selectedStatus,
                      ),
                    );
            }),
            label: Text(
              'Save',
              style: MyTextTheme.mediumBCB.copyWith(
                color: _getStatusColor(teacherWithAttendance.selectedStatus),
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: _getStatusColor(
                teacherWithAttendance.selectedStatus,
              ),
              side: BorderSide(
                color: _getStatusColor(teacherWithAttendance.selectedStatus),
              ),
              padding: AppPaddings.symmetric(v: 8, h: 12),
              shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
            ),
          ),
        ),
        Spacing.w(8),
        IconButton(
          onPressed: () {
            controller.updateTeacherAttendanceStatus(
              teacherId,
              AttendanceStatus.notMarked,
            );
            controller.updateTeacherAttendanceRemarks(teacherId, '');
          },
          icon: Icon(Icons.clear, color: Colors.grey[600], size: 20),
          tooltip: 'Clear Selection',
        ),
      ],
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

class TeacherAttendanceSummaryCard extends StatelessWidget {
  final Map<String, int> stats;
  final VoidCallback? onMarkAllPresent;
  final VoidCallback? onMarkAllAbsent;
  final VoidCallback? onClearAll;

  const TeacherAttendanceSummaryCard({
    super.key,
    required this.stats,
    this.onMarkAllPresent,
    this.onMarkAllAbsent,
    this.onClearAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20), // Increased padding
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Attendance Summary',
            style: MyTextTheme.bold(16, Colors.black87),
          ),
          Spacing.h(16),

          // Statistics row
          SizedBox(
            height: 90, // Increased height to prevent overflow
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStatItem('Total', stats['total'] ?? 0, Colors.blue),
                  Spacing.w(12),
                  _buildStatItem(
                    'Present',
                    stats['present'] ?? 0,
                    Colors.green,
                  ),
                  Spacing.w(12),
                  _buildStatItem('Absent', stats['absent'] ?? 0, Colors.red),
                  Spacing.w(12),
                  _buildStatItem(
                    'Half Day',
                    stats['half_day'] ?? 0,
                    Colors.orange,
                  ),
                  Spacing.w(12),
                  _buildStatItem(
                    'Not Marked',
                    stats['not_marked'] ?? 0,
                    Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int count, Color color) {
    return Container(
      width: 80, // Fixed width for consistency
      height: 90, // Increased height to prevent overflow
      padding: AppPaddings.all(
        8,
      ), // Reduced padding to give more space for content
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            count.toString(),
            style: MyTextTheme.bold(18, color), // Slightly smaller font
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Spacing.h(2), // Reduced spacing
          Text(
            label,
            style: MyTextTheme.normal(12, color), // Smaller font
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
