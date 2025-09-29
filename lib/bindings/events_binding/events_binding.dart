import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/events/events_controller.dart';

class GlobalEventsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GlobalEventsController());
  }
}
