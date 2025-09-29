import 'package:get/get.dart';
import '../../screens/admin/teacher_feedback/admin_teacher_feedback_controller.dart';

class AdminTeacherFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminTeacherFeedbackController>(() => AdminTeacherFeedbackController());
  }
}


