import 'package:get/get.dart';
import '../../screens/Accounts/student_registration/controllers/student_registration_controller.dart';

class StudentRegistrationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentRegistrationController>(
      () => StudentRegistrationController(),
    );
  }
}
