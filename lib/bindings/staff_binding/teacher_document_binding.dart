import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/controllers/teacher_document_controller.dart';

class TeacherDocumentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherDocumentController>(() => TeacherDocumentController());
  }
}
