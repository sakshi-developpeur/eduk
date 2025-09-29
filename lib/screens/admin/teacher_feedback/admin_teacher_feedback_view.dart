import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../core/value/dimension.dart';
import '../../../core/base/baseController.dart';
import '../../../data_modal/teacher_feedback_models.dart';
import 'admin_teacher_feedback_controller.dart';

class AdminTeacherFeedbackView extends BasePage<AdminTeacherFeedbackController> {
  const AdminTeacherFeedbackView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar:  MyAppbar(
        title: 'Teacher Feedback',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.loadFeedbacks,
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
            child: ListView.separated(
              itemCount: controller.feedbacks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final feedback = controller.feedbacks[i];
                return Container(
                  padding: AppPaddings.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppRadius.all(12),
                    boxShadow: [BoxShadow(color: AppColor.shadowColor, blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(child: Icon(Icons.person)),
                      Spacing.w(12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(feedback.teacherName ?? '-', style: MyTextTheme.mediumBCB),
                            Spacing.h(4),
                            Text(feedback.email ?? ''),
                            Spacing.h(4),
                            Text(feedback.description ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.visibility, color: Colors.indigo),
                        onPressed: () => _showDetails(feedback),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _showDetails(TeacherFeedbackModel feedback) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(12)),
        child: Padding(
          padding: AppPaddings.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Teacher Information', style: MyTextTheme.largeBCB),
                Spacing.h(12),
                _row('Name', feedback.teacherName ?? '-'),
                _row('Email', feedback.email ?? '-'),
                _row('Contact', feedback.contact ?? '-'),
                _row('Position', feedback.position ?? '-'),
                _row('Department', feedback.departmentName ?? '-'),
                _row('Teacher ID', '${feedback.teacherId ?? ''}'),
                Spacing.h(16),
                Text('Interview Information', style: MyTextTheme.largeBCB),
                Spacing.h(12),
                _row('Interview Date', feedback.interviewDate ?? '-'),
                _row('Interview Time', feedback.interviewTime ?? '-'),
                _row('Interview Mode', feedback.interviewMode ?? '-'),
                _row('Duration', feedback.interviewDuration ?? '-'),
                _row('Interviewer', feedback.interviewrName ?? '-'),
                _row('HR Name', feedback.hrName ?? '-'),
                Spacing.h(16),
                Text('Feedback & Evaluation', style: MyTextTheme.largeBCB),
                Spacing.h(8),
                _row('Designation', feedback.designationName ?? '-'),
                Spacing.h(12),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: Get.back, child: const Text('Close')),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String k, String v) {
    return Padding(
      padding: AppPaddings.symmetric(v: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 180, child: Text(k, style: MyTextTheme.mediumBCB)),
          Expanded(child: Text(v, style: MyTextTheme.mediumBCN)),
        ],
      ),
    );
  }
}


