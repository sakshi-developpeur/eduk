import 'package:get/get.dart';
import '../../screens/Student/exam_date_sheet/controllers/exam_date_sheet_controller.dart';

class ExamDateSheetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExamDateSheetController>(() => ExamDateSheetController());
  }
}

