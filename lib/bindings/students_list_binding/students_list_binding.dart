import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/students_list/controllers/students_list_controller.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/students_list/services/students_list_service.dart';

class StudentsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentsListService>(() => StudentsListService());
    Get.lazyPut<StudentsListController>(() => StudentsListController());
  }
}
