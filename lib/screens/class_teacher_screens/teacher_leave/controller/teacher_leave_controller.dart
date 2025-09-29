import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/get_all_teacher_leave.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/service/teacher_leave_service.dart';

class TeacherLeaveController extends BaseController {
  final TeacherLeaveService _service = TeacherLeaveService();

  @override
  void onInit() {
    super.onInit();
    fetchLeaveTypes();
  }

  RxList<GetAllTeacherLeaveById> leaveTypes = <GetAllTeacherLeaveById>[].obs;

  Future<void> fetchLeaveTypes() async {
    try {
      setLoadingState(true);
      final getTeacherLeave = await _service.getLeaveTypes();

      if (getTeacherLeave != null) {
        leaveTypes.value = getTeacherLeave;
      } else {
        leaveTypes.value = [];
      }
    } catch (e) {
      print('Error fetching leave types: $e');
      leaveTypes.value = [];
    } finally {
      setLoadingState(false);
    }
  }
}
