import 'package:get/get.dart';
import '../../screens/hr_screens/staff/controllers/teacher_registration_controller.dart';

class TeacherRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherRegistrationController>(
      () => TeacherRegistrationController(),
    );
  }
}
