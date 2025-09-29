import 'package:get/get.dart';
import '../../screens/hr_screens/notice/controllers/notice_controller.dart';

class NoticeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NoticeController>(() => NoticeController());
  }
}
