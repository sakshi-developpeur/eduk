import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/dashboard_models.dart';

class GlobalEventsController extends BaseController {
  final RxList<EventModel> events = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    events.value = Get.arguments['events'];
  }
}
