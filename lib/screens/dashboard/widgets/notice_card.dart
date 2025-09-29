import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../../../data_modal/dashboard_models.dart';

class NoticeCard extends StatelessWidget {
  final NoticeModel notice;
  final VoidCallback? onTap;

  const NoticeCard({super.key, required this.notice, this.onTap});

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
            color: _getPriorityColor().withOpacity(0.3),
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
                // Priority indicator
                Container(
                  width: 4.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: _getPriorityColor(),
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
                        notice.title ?? 'No Title',
                        style: MyTextTheme.mediumBCB.copyWith(
                          color: AppColor.textPrimary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Spacing.h(4),
                      if (notice.content != null)
                        Container(
                          padding: AppPaddings.symmetric(h: 8, v: 4),
                          decoration: BoxDecoration(
                            color: _getPriorityColor().withOpacity(0.1),
                            borderRadius: AppRadius.all(6),
                          ),
                          child: Text(
                            notice.content!,
                            style: MyTextTheme.smallBCB.copyWith(
                              color: _getPriorityColor(),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Priority badge
              ],
            ),

            Spacing.h(12),

            // Footer row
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
                  'Status: ',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textTertiary,
                  ),
                ),
                if (notice.status != null)
                  Container(
                    padding: AppPaddings.symmetric(h: 8, v: 4),
                    decoration: BoxDecoration(
                      color: _getPriorityColor(),
                      borderRadius: AppRadius.all(12),
                    ),
                    child: Text(
                      notice.status!.toUpperCase(),
                      style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getPriorityColor() {
    switch (notice.status?.toLowerCase()) {
      case 'approved':
        return AppColor.successColor;
      case 'pending':
        return AppColor.warningColor;
      case 'rejected':
        return AppColor.errorColor;
      default:
        return AppColor.primaryColor;
    }
  }
}
