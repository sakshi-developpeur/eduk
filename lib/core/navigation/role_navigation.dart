import 'package:get/get.dart';
import '../role/role_manager.dart';
import '../routes/app_routes.dart';

class RoleNavigation {
  static void navigateToRoleBasedDashboard() {
    final role = RoleManager.getCurrentRole();
    if (role == null) {
      Get.offAllNamed(AppRoutes.login);
      return;
    }

    switch (role) {
      case UserRole.STUDENT:
        Get.offAllNamed(AppRoutes.studentDashboard);
        break;
      case UserRole.TEACHER:
        Get.offAllNamed(AppRoutes.teacherDashboard);
        break;
      case UserRole.ADMIN:
        Get.offAllNamed(AppRoutes.adminDashboard);
        break;
      case UserRole.ACCOUNT:
        Get.offAllNamed(AppRoutes.accountDashboard);
        break;
      case UserRole.HR:
        Get.offAllNamed(AppRoutes.hrDashboard);
        break;
      case UserRole.CLASSTEACHER:
        Get.offAllNamed(AppRoutes.classTeacherDashboard);
        break;
      case UserRole.MANAGEMENT:
        Get.offAllNamed(AppRoutes.managementDashboard);
        break;
    }
  }

  static void navigateToStudentDashboard() {
    Get.toNamed(AppRoutes.studentDashboard);
  }

  static void navigateToTeacherDashboard() {
    Get.toNamed(AppRoutes.teacherDashboard);
  }

  static void navigateToAdminDashboard() {
    Get.toNamed(AppRoutes.adminDashboard);
  }

  static void navigateToAccountDashboard() {
    Get.toNamed(AppRoutes.accountDashboard);
  }

  static void navigateToHRDashboard() {
    Get.toNamed(AppRoutes.hrDashboard);
  }

  static void navigateToClassTeacherDashboard() {
    Get.toNamed(AppRoutes.classTeacherDashboard);
  }

  static void navigateToManagementDashboard() {
    Get.toNamed(AppRoutes.managementDashboard);
  }
}
