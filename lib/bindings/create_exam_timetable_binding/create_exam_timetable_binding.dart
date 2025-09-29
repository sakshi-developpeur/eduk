import 'package:get/get.dart';
import '../../screens/class_teacher_screens/create_exam_timetable/controllers/exam_timetable_controller.dart';
import '../../screens/class_teacher_screens/create_exam_timetable/services/exam_timetable_service.dart';

class CreateExamTimetableBinding extends Bindings {
  @override
  void dependencies() {
    // Register the service
    Get.lazyPut<ExamTimetableService>(() => ExamTimetableService());

    // Register the controller
    Get.lazyPut<ExamTimetableController>(() => ExamTimetableController());
  }
}
