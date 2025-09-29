import 'package:get/get.dart';
import '../../screens/hr_screens/teacher_feedback/controllers/teacher_feedback_controller.dart';

class TeacherFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherFeedbackController>(() => TeacherFeedbackController());
  }
}
