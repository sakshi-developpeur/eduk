import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/splash_screen/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
