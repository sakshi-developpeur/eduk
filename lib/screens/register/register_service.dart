import 'package:get/get.dart';
import '../../apihelper/api_provider/end_points.dart';
import '../../apihelper/repositories/apirepository.dart';
import '../../core/base/api_helper_mixin.dart';
import '../../core/base/navigation_service.dart';
import '../../data_modal/register_modal.dart';

class RegisterService with ApiHelperMixin, NavigationService {
  late ApiRepository _repository;

  RegisterService() {
    _repository = Get.find<ApiRepository>();
  }

  Future<bool> register(RegisterModal registerData) async {
    try {
      setLoadingState(true);

      // Convert RegisterModal to Map for API
      final body = registerData.toJson();

      final response = await _repository.postApi(EndPoints.signUp, body);

      // Check if response is successful (status code 200)
      if (response.statusCode == 200) {
        // Successful registration
        setLoadingState(false);
        showSuccessMessage(message: 'Registration successful');
        return true;
      } else {
        // Handle different status codes
        setLoadingState(false);
        final responseData = response.body;
        final errorMessage =
            responseData['data'] ??
            responseData['message'] ??
            'Registration failed';
        showErrorMessage(message: errorMessage);
        return false;
      }
    } catch (e) {
      setLoadingState(false);
      // Handle network errors and exceptions
      showErrorMessage(message: "Registration failed");
      return false;
    }
  }
}
