import 'package:get/get.dart';
import '../../screens/Student/student_home_work/controllers/homework_controller.dart';

class HomeworkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeworkController>(() => HomeworkController());
  }
}
