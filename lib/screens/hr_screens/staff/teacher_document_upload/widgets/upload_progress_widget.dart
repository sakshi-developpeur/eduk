import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/controllers/teacher_document_controller.dart';

class UploadProgressWidget extends StatelessWidget {
  final TeacherDocumentController controller;

  const UploadProgressWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.isUploading.value) {
        return const SizedBox.shrink();
      }

      return Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.infoColor.withOpacity(0.1),
          borderRadius: AppRadius.all(8),
          border: Border.all(color: AppColor.infoColor.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20.w,
              height: 20.h,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColor.infoColor),
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Uploading Documents...',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.infoColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacing.h(4),
                  Text(
                    'Please wait while we upload your documents',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
