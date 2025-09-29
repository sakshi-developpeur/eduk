import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/management/class_subject_management/controllers/class_subject_management_controller.dart';

class ClassSubjectManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassSubjectManagementController>(
      () => ClassSubjectManagementController(),
    );
  }
}


