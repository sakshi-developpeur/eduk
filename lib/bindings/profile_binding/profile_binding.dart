import 'package:get/get.dart';
import '../../screens/Student/student_profile/services/profile_service.dart';
import '../../screens/Student/student_profile/controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileService());
    Get.lazyPut(() => ProfileController());
  }
}
