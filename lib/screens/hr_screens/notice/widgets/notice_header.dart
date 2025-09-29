import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/notice_controller.dart';

class NoticeHeader extends StatelessWidget {
  final NoticeController controller;

  const NoticeHeader({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.all(16),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Notice Statistics',
                style: MyTextTheme.bold(18, AppColor.textPrimary),
              ),
              Obx(
                () => Text(
                  'Total: ${controller.statistics['total'] ?? 0}',
                  style: MyTextTheme.normal(14, AppColor.primaryColor),
                ),
              ),
            ],
          ),
          Spacing.h(16),
          Obx(
            () => Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Approved',
                    controller.statistics['approved'] ?? 0,
                    AppColor.successColor,
                    Icons.check_circle,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Pending',
                    controller.statistics['pending'] ?? 0,
                    AppColor.warningColor,
                    Icons.schedule,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Rejected',
                    controller.statistics['rejected'] ?? 0,
                    AppColor.errorColor,
                    Icons.cancel,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, int count, Color color, IconData icon) {
    return Container(
      padding: AppPaddings.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          Spacing.h(8),
          Text(count.toString(), style: MyTextTheme.bold(20, color)),
          Spacing.h(4),
          Text(
            title,
            style: MyTextTheme.normal(12, AppColor.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
