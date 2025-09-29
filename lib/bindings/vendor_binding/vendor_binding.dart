import 'package:get/get.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/services/vendor_service.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/controllers/vendor_controller.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/controllers/add_vendor_controller.dart';

class VendorBinding extends Bindings {
  @override
  void dependencies() {
    // Services
    Get.lazyPut<VendorService>(() => VendorService());

    // Controllers
    Get.lazyPut<VendorController>(() => VendorController());
    Get.lazyPut<AddVendorController>(() => AddVendorController());
  }
}
