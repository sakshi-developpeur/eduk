import 'package:get/get.dart';
import '../../screens/class_teacher_screens/teacher_profile/services/teacher_service.dart';
import '../../screens/class_teacher_screens/teacher_profile/controllers/teacher_profile_controller.dart';

class TeacherProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TeacherService());
    Get.lazyPut(() => TeacherProfileController());
  }
}
