import 'package:get/get.dart';
import '../bindings/counter_binding.dart';
import '../pages/auth/login_screen.dart';
import '../pages/auth/forgot_password_screen.dart';
import '../pages/dashboard/dashboard_screen.dart';
import '../pages/main/main_screen.dart';
import '../pages/menu/menu_list_screen.dart';
import '../pages/menu/create_menu_screen.dart';
import '../pages/menu/edit_menu_screen.dart';
import '../pages/menu/schedule_menu_screen.dart';
import '../pages/orders/orders_screen.dart';
import '../pages/orders/order_details_screen.dart';
import '../pages/payments/pending_payments_screen.dart';
import '../pages/messages/conversations_screen.dart';
import '../pages/messages/chat_screen.dart';
import '../pages/admin/sub_admins_screen.dart';
import '../pages/admin/create_sub_admin_screen.dart';
import '../pages/admin/change_ownership_screen.dart';
import '../pages/profile/my_profile_screen.dart';
import '../pages/profile/business_profile_screen.dart';
import '../pages/profile/change_password_screen.dart';
import '../pages/notifications/notifications_screen.dart';
import '../pages/analytics/analytics_screen.dart';
import '../pages/settings/notification_settings_screen.dart';
import '../pages/admin/edit_sub_admin_screen.dart';
import '../pages/profile/edit_profile_screen.dart';
import 'app_routes.dart';

/* Create all the routes for the application */
class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.FORGOT_PASSWORD,
      page: () => const ForgotPasswordScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.MAIN,
      page: () => const MainScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => const DashboardScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.MENU_LIST,
      page: () => const MenuListScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CREATE_MENU,
      page: () => const CreateMenuScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.EDIT_MENU,
      page: () => const EditMenuScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.SCHEDULE_MENU,
      page: () => const ScheduleMenuScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.ORDERS,
      page: () => const OrdersScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.ORDER_DETAILS,
      page: () => const OrderDetailsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.PENDING_PAYMENTS,
      page: () => const PendingPaymentsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CONVERSATIONS,
      page: () => const ConversationsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CHAT,
      page: () => const ChatScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.SUB_ADMINS,
      page: () => const SubAdminsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CREATE_SUB_ADMIN,
      page: () => const CreateSubAdminScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CHANGE_OWNERSHIP,
      page: () => const ChangeOwnershipScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.MY_PROFILE,
      page: () => const MyProfileScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.BUSINESS_PROFILE,
      page: () => const BusinessProfileScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.CHANGE_PASSWORD,
      page: () => const ChangePasswordScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.NOTIFICATIONS,
      page: () => const NotificationsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.ANALYTICS,
      page: () => const AnalyticsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.NOTIFICATION_SETTINGS,
      page: () => const NotificationSettingsScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.EDIT_SUB_ADMIN,
      page: () => const EditSubAdminScreen(),
      binding: CounterBinding(),
    ),
    GetPage(
      name: AppRoutes.EDIT_PROFILE,
      page: () => const EditProfileScreen(),
      binding: CounterBinding(),
    ),
  ];
}