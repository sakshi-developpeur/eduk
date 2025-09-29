import 'package:get/get.dart';
import '../../../core/base/baseController.dart';
import '../../../apihelper/repositories/apirepository.dart';
import '../../../apihelper/api_provider/end_points.dart';
import '../../../data_modal/teacher_feedback_models.dart';

class AdminTeacherFeedbackController extends BaseController {
  final ApiRepository _api = Get.find<ApiRepository>();
  final RxList<TeacherFeedbackModel> feedbacks = <TeacherFeedbackModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFeedbacks();
  }

  Future<void> loadFeedbacks() async {
    setLoadingState(true);
    try {
      final response = await _api.getApi(EndPoints.getAllTeacherFeedback);
      final List data = response.body?['data'] ?? [];
      feedbacks.assignAll(data.map((e) => TeacherFeedbackModel.fromJson(e)).toList());
    } catch (e) {
      print('Error fetching feedbacks: $e');
      showErrorMessage(message: 'Failed to load teacher feedbacks');
    } finally {
      setLoadingState(false);
    }
  }
}


