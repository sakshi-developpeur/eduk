import 'package:get/get.dart';
import '../../screens/management/class_management/controllers/class_management_controller.dart';

class ClassManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassManagementController>(() => ClassManagementController());
  }
}


