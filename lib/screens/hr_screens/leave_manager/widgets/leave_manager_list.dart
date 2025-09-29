import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/leave_manager_controller.dart';
import 'leave_manager_card.dart';

class LeaveManagerList extends StatelessWidget {
  final LeaveManagerController controller;

  const LeaveManagerList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppMargin.symmetric(h: 16, v: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Results header
          _buildResultsHeader(),

          Spacing.h(16),

          // Leave cards
          Obx(
            () => ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.displayedLeaves.length,
              itemBuilder: (context, index) {
                final leave = controller.displayedLeaves[index];
                return Padding(
                  padding: AppMargin.only(bottom: 12),
                  child: LeaveManagerCard(
                    leave: leave,
                    onStatusUpdate: (status) {
                      controller.updateLeaveStatus(
                        leaveId: leave.leaveId ?? 0,
                        status: status,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsHeader() {
    return Obx(
      () => Container(
        padding: AppPaddings.symmetric(h: 16, v: 12),
        decoration: BoxDecoration(
          color: AppColor.primaryColor.withOpacity(0.1),
          borderRadius: AppRadius.all(8),
          border: Border.all(
            color: AppColor.primaryColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.list_rounded, color: AppColor.primaryColor, size: 20.w),
            Spacing.w(8),
            Text(
              'Showing ${controller.filteredCount} of ${controller.totalCount} leave requests',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            if (controller.searchQuery.value.isNotEmpty ||
                controller.selectedStatus.value != 'All')
              GestureDetector(
                onTap: controller.clearFilters,
                child: Container(
                  padding: AppPaddings.symmetric(h: 8, v: 4),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: AppRadius.all(4),
                  ),
                  child: Text(
                    'Clear Filters',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.surfaceColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
