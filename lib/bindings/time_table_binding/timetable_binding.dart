import 'package:get/get.dart';
import '../../screens/Student/student_time_table/controllers/timetable_controller.dart';

class TimetableBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TimetableController());
  }
}
