import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/dashboard_models.dart';

class NoticeController extends BaseController {
  final RxList<NoticeModel> notices = <NoticeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    notices.value = Get.arguments['notices'];
  }
}
