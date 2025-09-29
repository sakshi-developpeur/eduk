import 'package:get/get.dart';
import '../../screens/management/section_management/controllers/section_management_controller.dart';

class SectionManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SectionManagementController>(() => SectionManagementController());
  }
}


