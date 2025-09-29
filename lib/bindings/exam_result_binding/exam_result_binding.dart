import 'package:get/get.dart';
import '../../screens/Student/student_exam_result/services/exam_result_service.dart';
import '../../screens/Student/student_exam_result/controllers/exam_result_controller.dart';

class ExamResultBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExamResultService());
    Get.lazyPut(() => ExamResultController());
  }
}
