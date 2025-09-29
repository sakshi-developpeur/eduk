import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/get_all_student_complain.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/service/all_complain_service.dart';

class AllComplainController extends BaseController {
  final AllComplainService _service = AllComplainService();
  var complainList = <GetAllStudentComplain>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchComplains();
  }

  Future<void> fetchComplains() async {
    setLoadingState(true);
    try {
      List<GetAllStudentComplain> complains = await _service.getAllComplains();
      complainList.value = complains;
    } catch (e) {
      complainList.value = [];
      showErrorMessage(message: 'Failed to load complains. Please try again.');
    } finally {
      setLoadingState(false);
    }
  }
}
