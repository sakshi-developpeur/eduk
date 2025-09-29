import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/submit_complain/controller/add_complain_controller.dart';

class SubmitComplainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddComplainController());
  }
}
