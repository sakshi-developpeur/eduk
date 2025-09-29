import 'package:get/get.dart';
import '../../screens/hr_screens/staff/teacher_details/controllers/teacher_details_controller.dart';

class TeacherDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherDetailsController>(() => TeacherDetailsController());
  }
}
