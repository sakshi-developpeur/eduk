import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/notice_models.dart';
import '../controllers/notice_controller.dart';

class NoticeList extends StatelessWidget {
  final NoticeController controller;

  const NoticeList({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.all(16),
      child: Obx(
        () => ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.displayedNotices.length,
          itemBuilder: (context, index) {
            final notice = controller.displayedNotices[index];
            return NoticeCard(notice: notice, controller: controller);
          },
        ),
      ),
    );
  }
}

class NoticeCard extends StatelessWidget {
  final NoticeModel notice;
  final NoticeController controller;

  const NoticeCard({Key? key, required this.notice, required this.controller})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.only(bottom: 12),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Expanded(
                child: Text(
                  notice.displayTitle,
                  style: MyTextTheme.bold(16, AppColor.textPrimary),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _buildStatusChip(notice.statusDisplay),
            ],
          ),

          Spacing.h(8),

          // Content
          Text(
            notice.displayContent,
            style: MyTextTheme.normal(14, AppColor.textSecondary),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          Spacing.h(12),

          // Action Buttons
        if (UserData().getLoginData.role!.toUpperCase() == "HR" ||
              UserData().getLoginData.role!.toUpperCase() == "ADMIN")  Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () => controller.navigateToEditNotice(notice),
                icon: Icon(Icons.edit, size: 16, color: AppColor.primaryColor),
                label: Text(
                  'Edit',
                  style: MyTextTheme.normal(12, AppColor.primaryColor),
                ),
              ),
              Spacing.w(8),
              Obx(
                () => TextButton.icon(
                  onPressed: controller.isDeletingNotice.value
                      ? null
                      : () => _showDeleteDialog(context, notice),
                  icon: controller.isDeletingNotice.value
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColor.errorColor,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.delete,
                          size: 16,
                          color: AppColor.errorColor,
                        ),
                  label: Text(
                    'Delete',
                    style: MyTextTheme.normal(12, AppColor.errorColor),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    IconData icon;

    switch (status.toLowerCase()) {
      case 'approved':
        color = AppColor.successColor;
        icon = Icons.check_circle;
        break;
      case 'rejected':
        color = AppColor.errorColor;
        icon = Icons.cancel;
        break;
      case 'pending':
        color = AppColor.warningColor;
        icon = Icons.schedule;
        break;
      default:
        color = AppColor.textSecondary;
        icon = Icons.help;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          Spacing.w(4),
          Text(status, style: MyTextTheme.normal(10, color)),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, NoticeModel notice) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Delete Notice',
            style: MyTextTheme.bold(16, AppColor.textPrimary),
          ),
          content: Text(
            'Are you sure you want to delete "${notice.displayTitle}"?',
            style: MyTextTheme.normal(14, AppColor.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: MyTextTheme.normal(14, AppColor.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                controller.deleteNotice(notice);
              },
              child: Text(
                'Delete',
                style: MyTextTheme.normal(14, AppColor.errorColor),
              ),
            ),
          ],
        );
      },
    );
  }
}
