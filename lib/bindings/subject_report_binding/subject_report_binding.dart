import 'package:get/get.dart';
import '../../screens/class_teacher_screens/subject_report/services/subject_report_service.dart';
import '../../screens/class_teacher_screens/subject_report/controllers/subject_report_controller.dart';

class SubjectReportBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<SubjectReportService>(() => SubjectReportService());

    // Controllers
    Get.lazyPut<SubjectReportController>(() => SubjectReportController());
  }
}
