import 'package:get/get.dart';
import '../../screens/management/subject_management/controllers/subject_management_controller.dart';

class SubjectManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubjectManagementController>(() => SubjectManagementController());
  }
}


