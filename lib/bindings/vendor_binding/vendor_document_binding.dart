import 'package:get/get.dart';
import '../../screens/hr_screens/vendors/add_vendor/controllers/vendor_document_controller.dart';

class VendorDocumentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VendorDocumentController>(() => VendorDocumentController());
  }
}
