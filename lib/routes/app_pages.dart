import 'package:get/get.dart';
import 'package:task_hub/controllers/auth_controller.dart';
import 'package:task_hub/screens/admin/admin_dashboard.dart';
import 'package:task_hub/screens/auth/login_screen.dart';
import 'package:task_hub/screens/auth/register_screen.dart';
import 'package:task_hub/screens/employee/employee_dashboard.dart';


class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String admin = '/admin';
  static const String employee = '/employee';
}

class AppPages {
  static String get initial {
    final authController = Get.find<AuthController>();
    return authController.getInitialRoute();
  }

  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.admin,
      page: () => const AdminDashboard(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.employee,
      page: () => const EmployeeDashboard(),
      transition: Transition.rightToLeft,
    ),
  ];
}
