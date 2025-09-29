import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../core/value/dimension.dart';
import '../../../core/base/baseController.dart';
import 'admin_notice_approval_controller.dart';
import '../../../data_modal/dashboard_models.dart';

class AdminNoticeApprovalView extends BasePage<AdminNoticeApprovalController> {
  const AdminNoticeApprovalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Notice Approval',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.loadNotices,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: AppPaddings.all(16),
          child: Column(
            children: [
              _buildFilters(),
              Spacing.h(12),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.all(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.shadowColor,
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: _buildTable(controller.filteredNotices),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildFilters() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search notices by title, content, or ID...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: AppRadius.all(12),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (v) => controller.search.value = v,
          ),
        ),
        Spacing.w(12),
        DropdownButton<String>(
          value: controller.filter.value,
          items: const [
            DropdownMenuItem(value: 'all', child: Text('All')),
            DropdownMenuItem(value: 'approved', child: Text('Approved')),
            DropdownMenuItem(value: 'rejected', child: Text('Rejected')),
            DropdownMenuItem(value: 'Pending', child: Text('Pending')),
          ],
          onChanged: (v) {
            if (v != null) controller.filter.value = v;
            controller.update();
          },
        ),
      ],
    );
  }

  Widget _buildTable(List<NoticeModel> rows) {
    return ListView.separated(
      itemCount: rows.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final n = rows[i];
        return ListTile(
          title: Text(n.title ?? '-', style: MyTextTheme.mediumBCB),
          subtitle: Text(
            n.content ?? '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          // leading: Text('#${n.noticeId ?? ''}', style: MyTextTheme.mediumBCN),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.visibility, color: Colors.indigo),
                onPressed: () => _showNoticeDialog(n),
              ),
              IconButton(
                icon: const Icon(Icons.check_circle, color: Colors.green),
                onPressed: () =>
                    controller.updateStatus(n.noticeId!, 'approved'),
              ),
              IconButton(
                icon: const Icon(Icons.cancel, color: Colors.red),
                onPressed: () =>
                    controller.updateStatus(n.noticeId!, 'rejected'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showNoticeDialog(NoticeModel n) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        child: Padding(
          padding: AppPaddings.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Notice Details', style: MyTextTheme.largeBCB),
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.cancel, color: AppColor.absentColor),
                  ),
                ],
              ),
              Spacing.h(12),
              _row('Notice ID', '#${n.noticeId ?? ''}'),
              _row('Title', n.title ?? '-'),
              _row('Content', n.content ?? '-'),
              _row('Status', (n.status ?? '').toUpperCase()),
              Spacing.h(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                spacing: 10,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.updateStatus(n.noticeId!, 'approved');
                      },
                      child: const Text('Approve'),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {
                        Get.back();
                        controller.updateStatus(n.noticeId!, 'rejected');
                      },
                      child: const Text('Reject'),
                      // child: const Text('Reject'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String k, String v) {
    return Padding(
      padding: AppPaddings.symmetric(v: 6),
      child: Row(
        children: [
          SizedBox(width: 140, child: Text(k, style: MyTextTheme.mediumBCB)),
          Expanded(child: Text(v, style: MyTextTheme.mediumBCN)),
        ],
      ),
    );
  }
}
