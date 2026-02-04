import 'package:get/get.dart';
import '../../presentation/routes/app_routes.dart';

class NavigationService {
  // Navigate to a specific route
  static Future<void> navigateTo(String route, {arguments}) async {
    await Get.toNamed(route, arguments: arguments);
  }

  // Navigate to a specific route and prevent going back
  static Future<void> navigateToAndReplace(String route, {arguments}) async {
    await Get.offNamed(route, arguments: arguments);
  }

  // Navigate to a specific route and clear all previous routes
  static Future<void> navigateToAndClear(String route, {arguments}) async {
    await Get.offAllNamed(route, arguments: arguments);
  }

  // Go back to previous route
  static void goBack() {
    Get.back();
  }

  // Go back n number of pages
  static void goBackN(int n) {
    for (int i = 0; i < n; i++) {
      Get.back();
    }
  }

  // Navigate to login
  static Future<void> goToLogin() async {
    await Get.offAllNamed(AppRoutes.LOGIN);
  }

  // Check if a route exists
  static bool canNavigateTo(String route) {
    return Get.routing.current == route || Get.routing.previous == route;
  }
}