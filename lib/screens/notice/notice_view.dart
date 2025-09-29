import 'package:flutter/material.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/dashboard/widgets/notice_card.dart';
import 'package:venture_edu_pro/screens/notice/notice_controller.dart';

class NoticeView extends BasePage<NoticeController> {
  const NoticeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Notice'),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppPaddings.all(16),
          child: Column(
            children: [
              ...controller.notices.map((notice) => NoticeCard(notice: notice)),
            ],
          ),
        ),
      ),
    );
  }
}
