import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import '../controllers/assignment_controller.dart';

class AssignmentListView extends BasePage<AssignmentController> {
  const AssignmentListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Assignments'),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primaryColor,
        onPressed: () => Get.toNamed(AppRoutes.addAssignment),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading) return const LoadingWidget();
        final items = controller.teacherHomework;
        if (items.isEmpty) return const NoDataFoundWidget();

        return ListView.separated(
          padding: AppPaddings.all(16),
          itemCount: items.length,
          separatorBuilder: (_, __) => Spacing.h(8),
          itemBuilder: (context, index) {
            final h = items[index];
            return Container(
              padding: AppPaddings.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: AppRadius.all(14),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.12),
                      borderRadius: AppRadius.all(8),
                    ),
                    child: Text(
                      h.subjectName,
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Spacing.w(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h.homeworkTitle ?? h.classworkTitle ?? '(No title)',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Spacing.h(4),
                        Text(
                          h.instructions.isNotEmpty
                              ? h.instructions
                              : (h.homeworkDescription ??
                                        h.classworkDescription ??
                                        '')
                                    .toString(),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: MyTextTheme.smallBCN.copyWith(
                            color: Colors.grey[700],
                          ),
                        ),
                        Spacing.h(6),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: Colors.grey[700],
                            ),
                            Spacing.w(6),
                            Text(
                              h.homeworkDate,
                              style: MyTextTheme.smallBCN.copyWith(
                                color: Colors.grey[800],
                              ),
                            ),
                            Spacing.w(12),
                            Icon(
                              Icons.school,
                              size: 14,
                              color: Colors.grey[700],
                            ),
                            Spacing.w(6),
                            Text(
                              h.className,
                              style: MyTextTheme.smallBCN.copyWith(
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
      backgroundColor: Colors.grey[50],
    );
  }
}
