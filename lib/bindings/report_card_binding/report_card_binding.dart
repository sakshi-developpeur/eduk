import 'package:get/get.dart';
import '../../screens/class_teacher_screens/report_card/services/report_card_service.dart';
import '../../screens/class_teacher_screens/report_card/controllers/report_card_controller.dart';

class ReportCardBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<ReportCardService>(() => ReportCardService());

    // Controllers
    Get.lazyPut<ReportCardController>(() => ReportCardController());
  }
}


