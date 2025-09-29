import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/event_controller.dart';
import '../../../../data_modal/event_models.dart';

class EventCard extends BasePage<EventController> {
  final EventModel event;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const EventCard({super.key, required this.event, this.onEdit, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: _getStatusColor(event.status ?? ''),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with status indicator
          Container(
            padding: AppPaddings.all(16),
            decoration: BoxDecoration(
              color: _getStatusColor(event.status ?? '').withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                // Status indicator
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _getStatusColor(event.status ?? ''),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  EventStatus.getDisplayName(event.status ?? ''),
                  style: MyTextTheme.smallBCB.copyWith(
                    color: _getStatusColor(event.status ?? ''),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                // Type badge
                Container(
                  padding: AppPaddings.symmetric(h: 8, v: 4),
                  decoration: BoxDecoration(
                    color: _getTypeColor(event.type ?? '').withOpacity(0.2),
                    borderRadius: AppRadius.all(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getTypeIcon(event.type ?? ''),
                        size: 12,
                        color: _getTypeColor(event.type ?? ''),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        EventType.getDisplayName(event.type ?? ''),
                        style: MyTextTheme.smallBCB.copyWith(
                          color: _getTypeColor(event.type ?? ''),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: AppPaddings.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  event.title ?? 'No Title',
                  style: MyTextTheme.bold(16, AppColor.primaryColor),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Date and Time
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 6),
                    Text(
                      controller.getFormattedDate(event.date),
                      style: MyTextTheme.smallBCB.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Text(
                      controller.getFormattedTime(event.time),
                      style: MyTextTheme.smallBCB.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Description
                Text(
                  event.description ?? 'No description',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),

                // Date indicators
                Row(
                  children: [
                    if (controller.isEventToday(event)) ...[
                      Container(
                        padding: AppPaddings.symmetric(h: 6, v: 2),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: AppRadius.all(4),
                          border: Border.all(
                            color: Colors.blue.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'Today',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: Colors.blue,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ] else if (controller.isEventUpcoming(event)) ...[
                      Container(
                        padding: AppPaddings.symmetric(h: 6, v: 2),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: AppRadius.all(4),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'Upcoming',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: Colors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ] else if (controller.isEventPast(event)) ...[
                      Container(
                        padding: AppPaddings.symmetric(h: 6, v: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: AppRadius.all(4),
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'Past',
                          style: MyTextTheme.smallBCB.copyWith(
                            color: Colors.grey[600],
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),

          // Action buttons
         if (UserData().getLoginData.role!.toUpperCase() == "HR" ||
    UserData().getLoginData.role!.toUpperCase() == "ADMIN")  Container(
            padding: AppPaddings.symmetric(h: 16, v: 12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onEdit,
                    icon: Icon(
                      Icons.edit,
                      size: 16,
                      color: AppColor.primaryColor,
                    ),
                    label: Text(
                      'Edit',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColor.primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(8),
                      ),
                      padding: AppPaddings.symmetric(v: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onDelete,
                    icon: Icon(Icons.delete, size: 16, color: Colors.red),
                    label: Text(
                      'Delete',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.all(8),
                      ),
                      padding: AppPaddings.symmetric(v: 8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case EventStatus.pending:
        return Colors.orange;
      case EventStatus.approved:
        return Colors.green;
      case EventStatus.upcoming:
        return Colors.blue;
      case EventStatus.completed:
        return Colors.purple;
      case EventStatus.cancelled:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case EventType.cultural:
        return Colors.purple;
      case EventType.competition:
        return Colors.orange;
      case EventType.event:
        return Colors.blue;
      case EventType.meeting:
        return Colors.green;
      case EventType.other:
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case EventType.cultural:
        return Icons.palette;
      case EventType.competition:
        return Icons.emoji_events;
      case EventType.event:
        return Icons.event;
      case EventType.meeting:
        return Icons.people;
      case EventType.other:
        return Icons.category;
      default:
        return Icons.category;
    }
  }
}
