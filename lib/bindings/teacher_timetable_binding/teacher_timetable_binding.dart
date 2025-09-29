import 'package:get/get.dart';
import '../../screens/class_teacher_screens/teacher_timeTable/controllers/teacher_timetable_controller.dart';
import '../../screens/class_teacher_screens/teacher_timeTable/services/teacher_timetable_service.dart';

class TeacherTimetableBinding extends Bindings {
  @override
  void dependencies() {
    // Service
    Get.lazyPut<TeacherTimetableService>(() => TeacherTimetableService());

    // Controller
    Get.lazyPut<TeacherTimetableController>(() => TeacherTimetableController());
  }
}
