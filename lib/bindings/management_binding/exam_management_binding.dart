import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/exam_management/controllers/exam_management_controller.dart';

class ExamManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExamManagementController>(
      () => ExamManagementController(),
    );
  }
}


