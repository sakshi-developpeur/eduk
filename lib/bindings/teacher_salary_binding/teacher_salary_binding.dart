import 'package:get/get.dart';
import '../../screens/Accounts/teacher_salary/controllers/teacher_salary_controller.dart';

class TeacherSalaryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherSalaryController>(() => TeacherSalaryController());
  }
}
