import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:venture_edu_pro/apihelper/api_provider/end_points.dart';
import 'package:venture_edu_pro/apihelper/repositories/apirepository.dart';
import 'package:venture_edu_pro/app_manager/user_data.dart';
import 'package:venture_edu_pro/core/base/api_helper_mixin.dart';
import 'package:venture_edu_pro/core/base/navigation_service.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/navigation/role_navigation.dart';
import 'package:venture_edu_pro/data_modal/student_models.dart';

class LoginService with ApiHelperMixin, NavigationService {
  late ApiRepository _repository;

  LoginService() {
    _repository = Get.find<ApiRepository>();
  }

  Future<bool> login(String email, String password) async {
    try {
      setLoadingState(true);

      var body = {'usernameOrPhone': email, 'password': password};

      final response = await _repository.postApi(EndPoints.login, body);

      // Check if response is successful (status code 200)
      if (response.statusCode == 200 && response.body['status'] == 200) {
        final responseData = response.body;
        // if (responseData['status'] == 200) {
        // Successful login
        setLoadingState(false);

        // Save user data to local storage
        await _saveUserData(responseData['data']);

        // Navigate to role-based dashboard
        RoleNavigation.navigateToRoleBasedDashboard();

        return true;
        // } else {
        //   // Login failed - show error message from API
        //   setLoadingState(false);
        //   final errorMessage =
        //       responseData['data'] ?? responseData['message'] ?? 'Login failed';
        //   showErrorMessage(message: errorMessage);
        //   return false;
        // }
      } else {
        // Handle different status codes
        setLoadingState(false);
        final responseData = response.body;
        final errorMessage =
            responseData['data'] ?? responseData['message'] ?? 'Login failed';
        showErrorMessage(message: errorMessage);
        return false;
      }
    } catch (e) {
      setLoadingState(false);
      // Handle network errors and exceptions
      showErrorMessage(message: "Login failed");
      return false;
    }
  }

  Future<StudentModel?> getStudentById(int studentId) async {
    try {
      var query = {'studentId': studentId.toString()};
      final response = await _repository.getApi(
        EndPoints.getStudentById,
        query: query,
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Student API Response: $data');
        print('Student API Response Type: ${data.runtimeType}');
        return StudentModel.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      print('Error getting student by ID: $e');
      return null;
    }
  }

  Future<TeacherProfileData?> getTeacherById(int teacherId) async {
    try {
      var query = {'teacherId': teacherId.toString()};
      final response = await _repository.getApi(
        EndPoints.getTeacherByID,
        query: query,
      );

      if (response.statusCode == 200) {
        final data = response.body;
        print('Student API Response: $data');
        print('Student API Response Type: ${data.runtimeType}');
        return TeacherProfileData.fromJson(data['data']);
      }
      return null;
    } catch (e) {
      print('Error getting student by ID: $e');
      return null;
    }
  }

  // Save user data to local storage
  Future<void> _saveUserData(Map<String, dynamic> responseData) async {
     Get.put(UserData());
    UserData().addLoginData(responseData);
    String role = responseData['role'].toUpperCase();
    if (role == 'STUDENT') {
      final student = await getStudentById(responseData['studentId']);
      UserData().addProfileData(student!);
    } else if (role == "CLASSTEACHER") {
      final teacher = await getTeacherById(responseData['teacherId']);
      UserData().addTeacherProfileData(teacher!);
    }
  }
}
