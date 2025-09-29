import 'package:get/get.dart';
import '../../app_manager/user_data.dart';

enum UserRole { STUDENT, TEACHER, ADMIN, ACCOUNT, HR, CLASSTEACHER, MANAGEMENT }

class RoleManager {
  static UserRole? getCurrentRole() {
    final roleString = UserData().getLoginData.role?.toUpperCase();
    if (roleString == null) return null;

    return UserRole.values.firstWhereOrNull((role) => role.name == roleString);
  }

  static bool hasRole(UserRole role) {
    return getCurrentRole() == role;
  }

  static bool hasAnyRole(List<UserRole> roles) {
    final currentRole = getCurrentRole();
    if (currentRole == null) return false;
    return roles.contains(currentRole);
  }

  static String getRoleDisplayName(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return 'Student';
      case UserRole.TEACHER:
        return 'Teacher';
      case UserRole.ADMIN:
        return 'Administrator';
      case UserRole.ACCOUNT:
        return 'Account Manager';
      case UserRole.HR:
        return 'HR Manager';
      case UserRole.CLASSTEACHER:
        return 'Class Teacher';
      case UserRole.MANAGEMENT:
        return 'Management';
    }
  }

  static String getRoleWelcomeMessage(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return 'Welcome back, Student!';
      case UserRole.TEACHER:
        return 'Welcome back, Teacher!';
      case UserRole.ADMIN:
        return 'Welcome back, Administrator!';
      case UserRole.ACCOUNT:
        return 'Welcome back, Account Manager!';
      case UserRole.HR:
        return 'Welcome back, HR Manager!';
      case UserRole.CLASSTEACHER:
        return 'Welcome back, Class Teacher!';
      case UserRole.MANAGEMENT:
        return 'Welcome back, Management!';
    }
  }

  static String getRoleDashboardTitle(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return 'Student Dashboard';
      case UserRole.TEACHER:
        return 'Teacher Dashboard';
      case UserRole.ADMIN:
        return 'Admin Dashboard';
      case UserRole.ACCOUNT:
        return 'Account Dashboard';
      case UserRole.HR:
        return 'HR Dashboard';
      case UserRole.CLASSTEACHER:
        return 'Class Teacher Dashboard';
      case UserRole.MANAGEMENT:
        return 'Management Dashboard';
    }
  }
}
