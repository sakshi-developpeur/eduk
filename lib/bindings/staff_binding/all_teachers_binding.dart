import 'package:get/get.dart';
import '../../screens/hr_screens/staff/controllers/all_teachers_controller.dart';

class AllTeachersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllTeachersController>(() => AllTeachersController());
  }
}
