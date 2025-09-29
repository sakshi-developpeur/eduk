import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../../../../data_modal/teacher_attendance_models.dart';

class AttendanceStatusDropdown extends StatelessWidget {
  final String selectedStatus;
  final Function(String) onChanged;
  final bool isEnabled;
  final String? hintText;

  const AttendanceStatusDropdown({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
    this.isEnabled = true,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isEnabled ? Colors.white : Colors.grey[100],
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: _getStatusColor(selectedStatus).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value:
            selectedStatus.isNotEmpty &&
                AttendanceStatus.allStatuses.contains(selectedStatus)
            ? selectedStatus
            : null,
        onChanged: isEnabled ? (value) => onChanged(value ?? '') : null,
        decoration: InputDecoration(
          hintText: hintText ?? 'Select Status',
          hintStyle: MyTextTheme.normal(14, Colors.grey[600]!),
          border: InputBorder.none,
          contentPadding: AppPaddings.symmetric(h: 16, v: 12),
          prefixIcon: Icon(
            _getStatusIcon(selectedStatus),
            color: _getStatusColor(selectedStatus),
            size: 20,
          ),
        ),
        style: MyTextTheme.mediumBCB.copyWith(
          color: _getStatusColor(selectedStatus),
        ),
        items: AttendanceStatus.allStatuses.toSet().toList().map((status) {
          return DropdownMenuItem<String>(
            value: status,
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getStatusColor(status),
                    shape: BoxShape.circle,
                  ),
                ),
                Spacing.w(12),
                Text(
                  AttendanceStatus.getDisplayName(status),
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: _getStatusColor(status),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        dropdownColor: Colors.white,
        icon: Icon(
          Icons.keyboard_arrow_down,
          color: _getStatusColor(selectedStatus),
        ),
        isExpanded: true,
        borderRadius: AppRadius.all(12),
      ),
    );
  }

  Color _getStatusColor(String status) {
    // Validate status and return default color for invalid statuses
    if (!AttendanceStatus.allStatuses.contains(status)) {
      return Colors.grey;
    }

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
        return Icons.check_circle;
      case AttendanceStatus.absent:
        return Icons.cancel;
      case AttendanceStatus.halfDay:
        return Icons.schedule;
      case AttendanceStatus.notMarked:
        return Icons.help_outline;
      default:
        return Icons.radio_button_unchecked;
    }
  }
}

class AttendanceStatusChip extends StatelessWidget {
  final String status;
  final VoidCallback? onTap;
  final bool isSelected;

  const AttendanceStatusChip({
    super.key,
    required this.status,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getStatusColor(status);
    final isActive = status != AttendanceStatus.notMarked;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.symmetric(h: 16, v: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.2)
              : isActive
              ? color.withOpacity(0.1)
              : Colors.grey[100],
          borderRadius: AppRadius.all(20),
          border: Border.all(
            color: isSelected ? color : color.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            Spacing.w(8),
            Text(
              AttendanceStatus.getDisplayName(status),
              style: MyTextTheme.mediumBCB.copyWith(color: color),
            ),
          ],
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
