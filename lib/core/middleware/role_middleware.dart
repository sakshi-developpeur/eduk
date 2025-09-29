import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../role/role_manager.dart';
import '../../app_manager/user_data.dart';
import '../routes/app_routes.dart';

class RoleMiddleware extends GetMiddleware {
  final UserRole requiredRole;

  RoleMiddleware({required this.requiredRole});

  @override
  RouteSettings? redirect(String? route) {
    // Check if user is logged in
    final userData = UserData().getLoginData;
    if (userData.role == null) {
      return const RouteSettings(name: AppRoutes.login);
    }

    // Check if user has access to this route
    if (!_hasAccess(requiredRole)) {
      // Redirect to appropriate dashboard based on user's actual role
      final currentRole = RoleManager.getCurrentRole();
      if (currentRole != null) {
        return RouteSettings(name: _getRoleBasedRoute(currentRole));
      } else {
        return const RouteSettings(name: AppRoutes.login);
      }
    }

    return null; // Allow navigation
  }

  bool _hasAccess(UserRole requiredRole) {
    // Direct role match
    if (RoleManager.hasRole(requiredRole)) return true;

    // Admin and Management can access HR and Account modules from their drawers
    final currentRole = RoleManager.getCurrentRole();
    if ((currentRole == UserRole.ADMIN || currentRole == UserRole.MANAGEMENT) &&
        (requiredRole == UserRole.HR || requiredRole == UserRole.ACCOUNT)) {
      return true;
    }

    return false;
  }

  String _getRoleBasedRoute(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return AppRoutes.studentDashboard;
      case UserRole.TEACHER:
        return AppRoutes.teacherDashboard;
      case UserRole.ADMIN:
        return AppRoutes.adminDashboard;
      case UserRole.ACCOUNT:
        return AppRoutes.accountDashboard;
      case UserRole.HR:
        return AppRoutes.hrDashboard;
      case UserRole.CLASSTEACHER:
        return AppRoutes.classTeacherDashboard;
      case UserRole.MANAGEMENT:
        return AppRoutes.managementDashboard;
    }
  }
}

class StudentRoleMiddleware extends RoleMiddleware {
  StudentRoleMiddleware() : super(requiredRole: UserRole.STUDENT);
}

class TeacherRoleMiddleware extends RoleMiddleware {
  TeacherRoleMiddleware() : super(requiredRole: UserRole.TEACHER);
}

class AdminRoleMiddleware extends RoleMiddleware {
  AdminRoleMiddleware() : super(requiredRole: UserRole.ADMIN);
}

class AccountRoleMiddleware extends RoleMiddleware {
  AccountRoleMiddleware() : super(requiredRole: UserRole.ACCOUNT);
}

class HRRoleMiddleware extends RoleMiddleware {
  HRRoleMiddleware() : super(requiredRole: UserRole.HR);
}

class ClassTeacherRoleMiddleware extends RoleMiddleware {
  ClassTeacherRoleMiddleware() : super(requiredRole: UserRole.CLASSTEACHER);
}

class AdminAndManagementRoleMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Check if user is logged in
    final userData = UserData().getLoginData;
    if (userData.role == null) {
      return const RouteSettings(name: AppRoutes.login);
    }

    // Check if user has Admin or Management role
    final currentRole = RoleManager.getCurrentRole();
    if (currentRole == UserRole.ADMIN || currentRole == UserRole.MANAGEMENT) {
      return null; // Allow navigation
    }

    // Redirect to appropriate dashboard based on user's actual role
    if (currentRole != null) {
      return RouteSettings(name: _getRoleBasedRoute(currentRole));
    } else {
      return const RouteSettings(name: AppRoutes.login);
    }
  }

  String _getRoleBasedRoute(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return AppRoutes.studentDashboard;
      case UserRole.TEACHER:
        return AppRoutes.teacherDashboard;
      case UserRole.ADMIN:
        return AppRoutes.adminDashboard;
      case UserRole.ACCOUNT:
        return AppRoutes.accountDashboard;
      case UserRole.HR:
        return AppRoutes.hrDashboard;
      case UserRole.CLASSTEACHER:
        return AppRoutes.classTeacherDashboard;
      case UserRole.MANAGEMENT:
        return AppRoutes.managementDashboard;
    }
  }
}

class HRAndAdminRoleMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Check if user is logged in
    final userData = UserData().getLoginData;
    if (userData.role == null) {
      return const RouteSettings(name: AppRoutes.login);
    }

    // Check if user has HR, Admin, or Management role
    final currentRole = RoleManager.getCurrentRole();
    if (currentRole == UserRole.HR || currentRole == UserRole.ADMIN || currentRole == UserRole.MANAGEMENT) {
      return null; // Allow navigation
    }

    // Redirect to appropriate dashboard based on user's actual role
    if (currentRole != null) {
      return RouteSettings(name: _getRoleBasedRoute(currentRole));
    } else {
      return const RouteSettings(name: AppRoutes.login);
    }
  }

  String _getRoleBasedRoute(UserRole role) {
    switch (role) {
      case UserRole.STUDENT:
        return AppRoutes.studentDashboard;
      case UserRole.TEACHER:
        return AppRoutes.teacherDashboard;
      case UserRole.ADMIN:
        return AppRoutes.adminDashboard;
      case UserRole.ACCOUNT:
        return AppRoutes.accountDashboard;
      case UserRole.HR:
        return AppRoutes.hrDashboard;
      case UserRole.CLASSTEACHER:
        return AppRoutes.classTeacherDashboard;
      case UserRole.MANAGEMENT:
        return AppRoutes.managementDashboard;
    }
  }
}

