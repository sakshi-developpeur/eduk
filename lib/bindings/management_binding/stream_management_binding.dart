import 'package:get/get.dart';
import '../../screens/management/stream_management/controllers/stream_management_controller.dart';

class StreamManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StreamManagementController>(() => StreamManagementController());
  }
}

