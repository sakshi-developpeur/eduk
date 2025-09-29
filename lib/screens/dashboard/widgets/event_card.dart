import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../../../data_modal/dashboard_models.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback? onTap;

  const EventCard({super.key, required this.event, this.onTap});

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
            color: _getEventTypeColor().withOpacity(0.3),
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
                // Event type icon
                Container(
                  padding: AppPaddings.all(8),
                  decoration: BoxDecoration(
                    color: _getEventTypeColor().withOpacity(0.1),
                    borderRadius: AppRadius.all(8),
                  ),
                  child: Icon(
                    _getEventIcon(),
                    color: _getEventTypeColor(),
                    size: 20.w,
                  ),
                ),
                Spacing.w(12),
                // Title and type
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title ?? 'No Title',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacing.h(4),
                      if (event.type != null)
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 4),
                          decoration: BoxDecoration(
                            color: _getEventTypeColor().withOpacity(0.1),
                            borderRadius: AppRadius.all(6),
                          ),
                          child: Text(
                            event.type!,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: _getEventTypeColor(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Status badge
                if (event.status != null)
                  Container(
                    padding: AppPaddings.symmetric(h: 8, v: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(),
                      borderRadius: AppRadius.all(12),
                    ),
                    child: Text(
                      event.status!.toUpperCase(),
                      style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                    ),
                  ),
              ],
            ),

            Spacing.h(12),

            // Description
            if (event.description != null)
              Text(
                event.description!,
                style: MyTextTheme.mediumBCN.copyWith(
                  color: AppColor.textSecondary,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

            Spacing.h(12),

            // Details row
            Row(
              children: [
                // Date and time
                Icon(
                  Icons.schedule_rounded,
                  color: AppColor.textTertiary,
                  size: 14.w,
                ),
                Spacing.w(4),
                Text(
                  '${event.date ?? ''} ${event.time ?? ''}',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textTertiary,
                  ),
                ),
                Spacing.w(16),

                // Location
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getEventTypeColor() {
    switch (event.type?.toLowerCase()) {
      case 'exam':
        return AppColor.examColor;
      case 'meeting':
        return AppColor.meetingColor;
      case 'holiday':
        return AppColor.holidayColor;
      case 'activity':
        return AppColor.activityColor;
      case 'assignment':
        return AppColor.assignmentColor;
      default:
        return AppColor.primaryColor;
    }
  }

  IconData _getEventIcon() {
    switch (event.type?.toLowerCase()) {
      case 'exam':
        return Icons.quiz_rounded;
      case 'meeting':
        return Icons.meeting_room_rounded;
      case 'holiday':
        return Icons.celebration_rounded;
      case 'activity':
        return Icons.sports_rounded;
      case 'assignment':
        return Icons.assignment_rounded;
      default:
        return Icons.event_rounded;
    }
  }

  Color _getStatusColor() {
    switch (event.status?.toLowerCase()) {
      case 'upcoming':
        return AppColor.infoColor;
      case 'ongoing':
        return AppColor.warningColor;
      case 'completed':
        return AppColor.successColor;
      case 'cancelled':
        return AppColor.errorColor;
      default:
        return AppColor.primaryColor;
    }
  }
}
