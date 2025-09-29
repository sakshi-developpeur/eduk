import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/event_controller.dart';

class EventStatisticsCard extends StatelessWidget {
  const EventStatisticsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EventController>();

    return Obx(() {
      final stats = controller.eventStats;
      final typeStats = controller.typeStats;

      return Container(
        margin: AppPaddings.only(bottom: 16),
        padding: AppPaddings.all(20),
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
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.analytics, color: AppColor.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Event Statistics',
                  style: MyTextTheme.bold(16, AppColor.primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Status Statistics
            Text(
              'By Status',
              style: MyTextTheme.smallBCB.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 90,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatItem(
                      'Total',
                      stats['total'] ?? 0,
                      Colors.blue,
                      Icons.event,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Pending',
                      stats['pending'] ?? 0,
                      Colors.orange,
                      Icons.pending,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Approved',
                      stats['approved'] ?? 0,
                      Colors.green,
                      Icons.check_circle,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Upcoming',
                      stats['upcoming'] ?? 0,
                      Colors.blue,
                      Icons.schedule,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Completed',
                      stats['completed'] ?? 0,
                      Colors.purple,
                      Icons.done_all,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Cancelled',
                      stats['cancelled'] ?? 0,
                      Colors.red,
                      Icons.cancel,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Type Statistics
            Text(
              'By Type',
              style: MyTextTheme.smallBCB.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 90,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatItem(
                      'Cultural',
                      typeStats['cultural'] ?? 0,
                      Colors.purple,
                      Icons.palette,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Competition',
                      typeStats['competition'] ?? 0,
                      Colors.orange,
                      Icons.emoji_events,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Event',
                      typeStats['event'] ?? 0,
                      Colors.blue,
                      Icons.event,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Meeting',
                      typeStats['meeting'] ?? 0,
                      Colors.green,
                      Icons.people,
                    ),
                    const SizedBox(width: 12),
                    _buildStatItem(
                      'Other',
                      typeStats['other'] ?? 0,
                      Colors.grey,
                      Icons.category,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStatItem(String label, int count, Color color, IconData icon) {
    return Container(
      width: 80,
      height: 90,
      padding: AppPaddings.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            count.toString(),
            style: MyTextTheme.bold(16, color),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(color: color, fontSize: 10),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
