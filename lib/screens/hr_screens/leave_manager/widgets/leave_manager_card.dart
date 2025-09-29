import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';

class LeaveManagerCard extends StatelessWidget {
  final LeaveModel leave;
  final Function(String) onStatusUpdate;

  const LeaveManagerCard({
    super.key,
    required this.leave,
    required this.onStatusUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: _getStatusColor(leave.status).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with teacher name and status
          _buildHeader(),

          Spacing.h(12),

          // Leave details
          _buildLeaveDetails(),

          Spacing.h(16),

          // Action buttons
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        // Teacher avatar
        CircleAvatar(
          radius: 20.r,
          backgroundColor: AppColor.primaryColor.withOpacity(0.1),
          child: Text(
            (leave.teacherName ?? 'T')[0].toUpperCase(),
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Spacing.w(12),

        // Teacher name and leave type
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                leave.teacherName ?? 'Unknown Teacher',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Spacing.h(2),
              Text(
                leave.leaveType ?? 'Leave Request',
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),

        // Status badge
        _buildStatusBadge(leave.status),
      ],
    );
  }

  Widget _buildLeaveDetails() {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(8),
      ),
      child: Column(
        children: [
          // Date range
          _buildDetailRow(
            Icons.calendar_today_rounded,
            'Date Range',
            '${_formatDate(leave.fromDate)} - ${_formatDate(leave.toDate)}',
          ),

          Spacing.h(8),

          // Duration
          _buildDetailRow(
            Icons.schedule_rounded,
            'Duration',
            '${leave.noOfDays ?? 0} day${(leave.noOfDays ?? 0) > 1 ? 's' : ''}',
          ),

          Spacing.h(8),

          // Request date
          _buildDetailRow(
            Icons.event_rounded,
            'Requested',
            _formatDate(leave.requestDate),
          ),

          if (leave.reason?.isNotEmpty == true) ...[
            Spacing.h(8),
            _buildDetailRow(
              Icons.description_rounded,
              'Reason',
              leave.reason ?? '',
              isReason: true,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    bool isReason = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColor.textSecondary, size: 16.w),
        Spacing.w(8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacing.h(2),
              Text(
                value,
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
                maxLines: isReason ? 3 : 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        // Status update section
        if (leave.status?.toLowerCase() == 'pending') ...[
          Row(
            children: [
              Icon(
                Icons.edit_rounded,
                color: AppColor.primaryColor,
                size: 16.w,
              ),
              Spacing.w(8),
              Text(
                'Update Status:',
                style: MyTextTheme.smallBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Spacing.h(8),
          _buildStatusDropdown(),
          Spacing.h(12),
        ],

        // Action buttons row
        Row(
          children: [
            // View details button
            Flexible(
              flex: 2,
              child: OutlinedButton.icon(
                onPressed: () => _showLeaveDetails(),
                icon: Icon(
                  Icons.visibility_rounded,
                  size: 16.w,
                  color: AppColor.primaryColor,
                ),
                label: Text(
                  'View Details',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColor.primaryColor),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.all(8)),
                  padding: AppPaddings.symmetric(h: 8, v: 8),
                  minimumSize: Size(0, 36.h),
                ),
              ),
            ),

            if (leave.status?.toLowerCase() == 'pending') ...[
              Spacing.w(8),
              // Quick approve button
              Flexible(
                flex: 1,
                child: ElevatedButton.icon(
                  onPressed: () => onStatusUpdate('approved'),
                  icon: Icon(
                    Icons.check_rounded,
                    size: 16.w,
                    color: AppColor.surfaceColor,
                  ),
                  label: Text(
                    'Approve',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.successColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all(8),
                    ),
                    padding: AppPaddings.symmetric(h: 6, v: 8),
                    minimumSize: Size(0, 36.h),
                  ),
                ),
              ),
              Spacing.w(8),
              // Quick reject button
              Flexible(
                flex: 1,
                child: ElevatedButton.icon(
                  onPressed: () => onStatusUpdate('rejected'),
                  icon: Icon(
                    Icons.close_rounded,
                    size: 16.w,
                    color: AppColor.surfaceColor,
                  ),
                  label: Text(
                    'Reject',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.errorColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.all(8),
                    ),
                    padding: AppPaddings.symmetric(h: 6, v: 8),
                    minimumSize: Size(0, 36.h),
                  ),
                ),
              ),
            ] else ...[
              // Add spacer to maintain consistent layout
              const Spacer(),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildStatusDropdown() {
    // Only show Approved and Rejected options for status updates
    final statusOptions = ['approved', 'rejected'];
    final currentStatus = leave.status?.toLowerCase() ?? 'pending';

    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 8),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(8),
        border: Border.all(color: AppColor.borderColor, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: statusOptions.contains(currentStatus) ? currentStatus : null,
          isExpanded: true,
          hint: Text(
            'Choose Action',
            style: MyTextTheme.smallBCB.copyWith(color: AppColor.textSecondary),
          ),
          items: statusOptions.map((String status) {
            return DropdownMenuItem<String>(
              value: status,
              child: Row(
                children: [
                  Icon(
                    _getStatusIcon(status),
                    color: _getStatusColor(status),
                    size: 16.w,
                  ),
                  Spacing.w(8),
                  Text(
                    status.toUpperCase(),
                    style: MyTextTheme.smallBCB.copyWith(
                      color: _getStatusColor(status),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (String? newStatus) {
            if (newStatus != null && newStatus != leave.status) {
              onStatusUpdate(newStatus);
            }
          },
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColor.textSecondary,
            size: 16.w,
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String? status) {
    final color = _getStatusColor(status);
    final icon = _getStatusIcon(status);

    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(12),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14.w),
          Spacing.w(4),
          Text(
            (status ?? 'pending').toUpperCase(),
            style: MyTextTheme.smallBCB.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return AppColor.successColor;
      case 'pending':
        return AppColor.warningColor;
      case 'rejected':
        return AppColor.errorColor;
      default:
        return AppColor.textSecondary;
    }
  }

  IconData _getStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.schedule_rounded;
      case 'rejected':
        return Icons.cancel_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return 'N/A';

    try {
      final parsedDate = DateTime.parse(date);
      return '${parsedDate.day}/${parsedDate.month}/${parsedDate.year}';
    } catch (e) {
      return date;
    }
  }

  void _showLeaveDetails() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'Leave Request Details',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailItem('Teacher', leave.teacherName ?? 'N/A'),
              _buildDetailItem('Leave Type', leave.leaveType ?? 'N/A'),
              _buildDetailItem('From Date', _formatDate(leave.fromDate)),
              _buildDetailItem('To Date', _formatDate(leave.toDate)),
              _buildDetailItem('Duration', '${leave.noOfDays ?? 0} days'),
              _buildDetailItem('Request Date', _formatDate(leave.requestDate)),
              _buildDetailItem(
                'Status',
                (leave.status ?? 'pending').toUpperCase(),
              ),
              if (leave.reason?.isNotEmpty == true)
                _buildDetailItem(
                  'Reason',
                  leave.reason ?? 'N/A',
                  isReason: true,
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Close',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, {bool isReason = false}) {
    return Padding(
      padding: AppMargin.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: MyTextTheme.smallBCN.copyWith(
              color: AppColor.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacing.h(2),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
            maxLines: isReason ? 5 : 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
