import 'package:get/get.dart';
import '../bindings/counter_binding.dart';
import '../pages/detail_page.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/settings_page.dart';
import 'app_routes.dart';

/* Create all the routes for the application */
class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomePage(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.DETAIL,
      page: () => const DetailPage(),
      binding: CounterBinding(), // Reuse the same binding for this example
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfilePage(),
      binding: CounterBinding(), // Reuse the same binding for this example
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsPage(),
      binding: CounterBinding(), // Reuse the same binding for this example
    ),
  ];
}