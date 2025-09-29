import 'package:get/get.dart';
import '../../screens/hr_screens/notice/add_notice/controllers/add_notice_controller.dart';

class AddNoticeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNoticeController>(() => AddNoticeController());
  }
}
