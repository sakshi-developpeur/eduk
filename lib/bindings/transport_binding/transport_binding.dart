import 'package:get/get.dart';
import '../../screens/Student/transport/services/transport_service.dart';
import '../../screens/Student/transport/controllers/transport_controller.dart';

class TransportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TransportService());
    Get.lazyPut(() => TransportController());
  }
}
