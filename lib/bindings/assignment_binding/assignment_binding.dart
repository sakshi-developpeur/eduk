import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/assignment/controllers/assignment_controller.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/assignment/services/assignment_service.dart';

class AssignmentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssignmentService>(() => AssignmentService());
    Get.lazyPut<AssignmentController>(() => AssignmentController());
  }
}
