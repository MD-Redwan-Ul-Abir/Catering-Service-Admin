abstract class AppRoutes {
  // Prevent instantiation of this class
  AppRoutes._();

  // Define route names
  static const LOGIN = '/login';
  static const FORGOT_PASSWORD = '/forgot-password';
  static const MAIN = '/main';           // Main screen with bottom navigation
  static const DASHBOARD = '/dashboard';
  static const MENU_LIST = '/menu-list';
  static const CREATE_MENU = '/create-menu';
  static const EDIT_MENU = '/edit-menu';
  static const SCHEDULE_MENU = '/schedule-menu';
  static const ORDERS = '/orders';
  static const ORDER_DETAILS = '/order-details';
  static const PENDING_PAYMENTS = '/pending-payments';
  static const CONVERSATIONS = '/conversations';
  static const CHAT = '/chat';
  static const SUB_ADMINS = '/sub-admins';
  static const CREATE_SUB_ADMIN = '/create-sub-admin';
  static const CHANGE_OWNERSHIP = '/change-ownership';
  static const MY_PROFILE = '/my-profile';
  static const BUSINESS_PROFILE = '/business-profile';
  static const CHANGE_PASSWORD = '/change-password';
  static const NOTIFICATIONS = '/notifications';
  static const ANALYTICS = '/analytics';
  static const NOTIFICATION_SETTINGS = '/notification-settings';
  static const EDIT_SUB_ADMIN = '/edit-sub-admin';
  static const EDIT_PROFILE = '/edit-profile';
}