import 'package:get/get.dart';
import '../../screens/Student/student_attendance/services/attendance_service.dart';
import '../../screens/Student/student_attendance/controllers/attendance_controller.dart';

class AttendanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AttendanceService());
    Get.lazyPut(() => AttendanceController());
  }
}
