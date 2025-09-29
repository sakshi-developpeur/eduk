import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/controller/all_complain_controller.dart';

class GetStudentComplainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AllComplainController());
  }
}
