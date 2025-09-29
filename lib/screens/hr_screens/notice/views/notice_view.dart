import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import '../../../../core/base/baseController.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../app_manager/loading_widget.dart';
import '../controllers/notice_controller.dart';
import '../widgets/notice_header.dart';
import '../widgets/notice_search_filter.dart';
import '../widgets/notice_list.dart';

class NoticeView extends BasePage<NoticeController> {
  const NoticeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Notice Management',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.refreshNotices,
            icon: Icon(Icons.refresh),
          ),

         if (UserData().getLoginData.role!.toUpperCase() == "HR" ||
              UserData().getLoginData.role!.toUpperCase() == "ADMIN") IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.navigateToAddNotice,
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              // Header with statistics
              NoticeHeader(controller: controller),

              // Search and Filter
              NoticeSearchFilter(controller: controller),

              // Notice List
              Obx(() {
                if (controller.displayedNotices.isEmpty) {
                  return const NoDataFoundWidget();
                }

                return NoticeList(controller: controller);
              }),
            ],
          ),
        );
      }),
    );
  }
}
