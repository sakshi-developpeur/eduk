import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../../../data_modal/dashboard_models.dart';

class ComplaintCard extends StatelessWidget {
  final ComplaintModel complaint;
  final VoidCallback? onTap;

  const ComplaintCard({super.key, required this.complaint, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: AppMargin.only(bottom: 12),
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          border: Border.all(
            color: _getStatusColor().withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                // Status indicator
                Container(
                  width: 4.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: _getStatusColor(),
                    borderRadius: AppRadius.all(2),
                  ),
                ),
                Spacing.w(12),
                // Title and category
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        complaint.title ?? 'No Title',
                        style: MyTextTheme.mediumBCB,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacing.h(4),
                      if (complaint.category != null)
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor().withOpacity(0.1),
                            borderRadius: AppRadius.all(6),
                          ),
                          child: Text(
                            complaint.category!,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: _getStatusColor(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: AppPaddings.symmetric(h: 8, v: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Text(
                    complaint.status?.toUpperCase() ?? 'UNKNOWN',
                    style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),

            Spacing.h(12),

            // Description
            if (complaint.description != null)
              Text(
                complaint.description!,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  height: 1.4,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),

            Spacing.h(12),

            // Priority and date row
            Row(
              children: [
                // Priority
                if (complaint.priority != null) ...[
                  Container(
                    padding: AppPaddings.symmetric(h: 8, v: 4),
                    decoration: BoxDecoration(
                      color: _getPriorityColor().withOpacity(0.1),
                      borderRadius: AppRadius.all(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.flag_rounded,
                          color: _getPriorityColor(),
                          size: 12.w,
                        ),
                        Spacing.w(4),
                        Text(
                          complaint.priority!.toUpperCase(),
                          style: MyTextTheme.smallBCB.copyWith(
                            color: _getPriorityColor(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacing.w(12),
                ],
                // Date and time
                Icon(
                  Icons.schedule_rounded,
                  color: AppColor.textTertiary,
                  size: 14.w,
                ),
                Spacing.w(4),
                Text(
                  '${complaint.date ?? ''} ${complaint.time ?? ''}',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textTertiary,
                  ),
                ),
              ],
            ),

            // Student name and assigned to
            if (complaint.studentName != null ||
                complaint.assignedTo != null) ...[
              Spacing.h(8),
              Row(
                children: [
                  if (complaint.studentName != null) ...[
                    Icon(
                      Icons.person_rounded,
                      color: AppColor.textTertiary,
                      size: 14.w,
                    ),
                    Spacing.w(4),
                    Text(
                      complaint.studentName!,
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textTertiary,
                      ),
                    ),
                    Spacing.w(16),
                  ],
                  if (complaint.assignedTo != null) ...[
                    Icon(
                      Icons.assignment_ind_rounded,
                      color: AppColor.textTertiary,
                      size: 14.w,
                    ),
                    Spacing.w(4),
                    Text(
                      'Assigned to: ${complaint.assignedTo!}',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textTertiary,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (complaint.status?.toLowerCase()) {
      case 'pending':
        return AppColor.warningColor;
      case 'in_progress':
        return AppColor.infoColor;
      case 'resolved':
        return AppColor.successColor;
      case 'rejected':
        return AppColor.errorColor;
      default:
        return AppColor.primaryColor;
    }
  }

  Color _getPriorityColor() {
    switch (complaint.priority?.toLowerCase()) {
      case 'high':
        return AppColor.errorColor;
      case 'medium':
        return AppColor.warningColor;
      case 'low':
        return AppColor.successColor;
      default:
        return AppColor.primaryColor;
    }
  }
}
