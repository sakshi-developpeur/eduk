import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../controllers/leave_manager_controller.dart';
import '../widgets/leave_manager_header.dart';
import '../widgets/leave_manager_search_filter.dart';
import '../widgets/leave_manager_list.dart';

class LeaveManagerView extends BasePage<LeaveManagerController> {
  const LeaveManagerView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Leave Management',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.refreshLeaves,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoadingLeaves.value) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Header with statistics
              LeaveManagerHeader(controller: controller),

              // Search and Filter
              LeaveManagerSearchFilter(controller: controller),

              // Leave List
              Obx(() {
                if (controller.displayedLeaves.isEmpty) {
                  return const NoDataFoundWidget();
                }

                return LeaveManagerList(controller: controller);
              }),
            ],
          ),
        );
      }),
    );
  }
}
