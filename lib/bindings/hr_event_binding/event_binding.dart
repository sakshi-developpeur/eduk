import 'package:get/get.dart';
import '../../screens/hr_screens/events/controllers/event_controller.dart';
import '../../screens/hr_screens/events/services/event_service.dart';

class EventBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EventService>(() => EventService());
    Get.lazyPut<EventController>(() => EventController());
  }
}
