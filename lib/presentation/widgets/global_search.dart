import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';
import '../routes/app_routes.dart';

class _SearchItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;
  final List<String> keywords;

  const _SearchItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.route,
    this.keywords = const [],
  });
}

final List<_SearchItem> _allSearchItems = [
  _SearchItem(
    title: 'Dashboard',
    subtitle: 'Overview, stats & insights',
    icon: Icons.dashboard_rounded,
    color: AppColors.primary,
    route: AppRoutes.MAIN,
    keywords: ['home', 'overview', 'stats', 'analytics', 'summary'],
  ),
  _SearchItem(
    title: 'My Profile',
    subtitle: 'View and edit your profile',
    icon: Icons.person_outline_rounded,
    color: AppColors.accent,
    route: AppRoutes.MY_PROFILE,
    keywords: ['account', 'profile', 'personal', 'info', 'me'],
  ),
  _SearchItem(
    title: 'Edit Profile',
    subtitle: 'Update your personal information',
    icon: Icons.edit_outlined,
    color: AppColors.accent,
    route: AppRoutes.EDIT_PROFILE,
    keywords: ['update', 'change', 'name', 'phone', 'photo'],
  ),
  _SearchItem(
    title: 'Menu Management',
    subtitle: 'View and manage menu items',
    icon: Icons.restaurant_menu_rounded,
    color: AppColors.secondary,
    route: AppRoutes.MENU_LIST,
    keywords: ['food', 'items', 'meals', 'dishes', 'menu'],
  ),
  _SearchItem(
    title: 'Create Menu',
    subtitle: 'Add a new menu item',
    icon: Icons.add_circle_outline_rounded,
    color: AppColors.primary,
    route: AppRoutes.CREATE_MENU,
    keywords: ['add', 'new', 'food', 'item', 'create'],
  ),
  _SearchItem(
    title: 'Schedule Menu',
    subtitle: 'Schedule menu for upcoming dates',
    icon: Icons.calendar_today_rounded,
    color: AppColors.preparing,
    route: AppRoutes.SCHEDULE_MENU,
    keywords: ['schedule', 'calendar', 'date', 'plan', 'upcoming'],
  ),
  _SearchItem(
    title: 'Orders',
    subtitle: 'View and manage all orders',
    icon: Icons.receipt_long_rounded,
    color: AppColors.info,
    route: AppRoutes.ORDERS,
    keywords: ['order', 'manage', 'status', 'delivery', 'list'],
  ),
  _SearchItem(
    title: 'Pending Payments',
    subtitle: 'View pending payment details',
    icon: Icons.payment_rounded,
    color: AppColors.warning,
    route: AppRoutes.PENDING_PAYMENTS,
    keywords: ['payment', 'money', 'pending', 'due', 'billing'],
  ),
  _SearchItem(
    title: 'Conversations',
    subtitle: 'Chat with customers',
    icon: Icons.chat_bubble_outline_rounded,
    color: AppColors.confirmed,
    route: AppRoutes.CONVERSATIONS,
    keywords: ['chat', 'message', 'talk', 'customer', 'support'],
  ),
  _SearchItem(
    title: 'Sub Admins',
    subtitle: 'Manage sub admin accounts',
    icon: Icons.group_outlined,
    color: AppColors.primaryDark,
    route: AppRoutes.SUB_ADMINS,
    keywords: ['admin', 'team', 'staff', 'members', 'manage'],
  ),
  _SearchItem(
    title: 'Create Sub Admin',
    subtitle: 'Add a new sub admin',
    icon: Icons.person_add_outlined,
    color: AppColors.primary,
    route: AppRoutes.CREATE_SUB_ADMIN,
    keywords: ['add', 'new', 'admin', 'invite', 'staff'],
  ),
  _SearchItem(
    title: 'Business Profile',
    subtitle: 'Your business details',
    icon: Icons.storefront_rounded,
    color: AppColors.secondary,
    route: AppRoutes.BUSINESS_PROFILE,
    keywords: ['business', 'company', 'shop', 'store', 'brand'],
  ),
  _SearchItem(
    title: 'Change Password',
    subtitle: 'Update your account password',
    icon: Icons.lock_outline_rounded,
    color: AppColors.error,
    route: AppRoutes.CHANGE_PASSWORD,
    keywords: ['password', 'security', 'reset', 'update', 'change'],
  ),
  _SearchItem(
    title: 'Change Ownership',
    subtitle: 'Transfer super admin rights',
    icon: Icons.swap_horiz_rounded,
    color: AppColors.preparing,
    route: AppRoutes.CHANGE_OWNERSHIP,
    keywords: ['transfer', 'owner', 'rights', 'super admin'],
  ),
  _SearchItem(
    title: 'Notifications',
    subtitle: 'View all notifications',
    icon: Icons.notifications_outlined,
    color: AppColors.warning,
    route: AppRoutes.NOTIFICATIONS,
    keywords: ['alerts', 'notify', 'bell', 'updates'],
  ),
  _SearchItem(
    title: 'Notification Settings',
    subtitle: 'Configure notification preferences',
    icon: Icons.notifications_active_outlined,
    color: AppColors.info,
    route: AppRoutes.NOTIFICATION_SETTINGS,
    keywords: ['settings', 'preferences', 'push', 'configure'],
  ),
  _SearchItem(
    title: 'Analytics',
    subtitle: 'View detailed analytics & reports',
    icon: Icons.bar_chart_rounded,
    color: AppColors.accent,
    route: AppRoutes.ANALYTICS,
    keywords: ['reports', 'charts', 'data', 'statistics', 'graph'],
  ),
];

/// Opens a global search bottom sheet.
void showGlobalSearch(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _GlobalSearchSheet(),
  );
}

class _GlobalSearchSheet extends StatefulWidget {
  const _GlobalSearchSheet();

  @override
  State<_GlobalSearchSheet> createState() => _GlobalSearchSheetState();
}

class _GlobalSearchSheetState extends State<_GlobalSearchSheet> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  List<_SearchItem> _results = [];
  bool _showAll = true;

  @override
  void initState() {
    super.initState();
    _results = _allSearchItems;
    // Auto-focus the search field
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      setState(() {
        _results = _allSearchItems;
        _showAll = true;
      });
      return;
    }

    setState(() {
      _showAll = false;
      _results = _allSearchItems.where((item) {
        final titleMatch = item.title.toLowerCase().contains(q);
        final subtitleMatch = item.subtitle.toLowerCase().contains(q);
        final keywordMatch = item.keywords.any((k) => k.contains(q));
        return titleMatch || subtitleMatch || keywordMatch;
      }).toList();
    });
  }

  void _navigateTo(_SearchItem item) {
    Navigator.pop(context); // Close sheet
    Get.toNamed(item.route);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: EdgeInsets.only(top: 10.h),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.grey300,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          // Search bar
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.grey50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.grey200, width: 1),
              ),
              child: Row(
                children: [
                  SizedBox(width: 14.w),
                  Icon(
                    Icons.search_rounded,
                    size: 20.sp,
                    color: AppColors.grey400,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: _onSearch,
                      style: AppTextStyle.bodyMedium.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search screens, settings, features...',
                        hintStyle: AppTextStyle.bodyMedium.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.grey400,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 14.h,
                        ),
                      ),
                    ),
                  ),
                  if (_controller.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _controller.clear();
                        _onSearch('');
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 14.w),
                        child: Icon(
                          Icons.close_rounded,
                          size: 18.sp,
                          color: AppColors.grey400,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Section label
          Padding(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 4.h),
            child: Row(
              children: [
                Text(
                  _showAll ? 'All Screens' : '${_results.length} results',
                  style: AppTextStyle.labelMedium.copyWith(
                    color: AppColors.grey500,
                    fontSize: 11.sp,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          // Results
          Expanded(
            child: _results.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(
                      20.w,
                      8.h,
                      20.w,
                      bottomInset + 20.h,
                    ),
                    itemCount: _results.length,
                    separatorBuilder: (_, __) => SizedBox(height: 4.h),
                    itemBuilder: (_, i) => _buildResultTile(_results[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultTile(_SearchItem item) {
    final q = _controller.text.trim().toLowerCase();

    return GestureDetector(
      onTap: () => _navigateTo(item),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.grey100, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: item.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                item.icon,
                size: 20.sp,
                color: item.color,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHighlightedText(
                    item.title,
                    q,
                    AppTextStyle.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    item.subtitle,
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.grey500,
                      fontSize: 11.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14.sp,
              color: AppColors.grey300,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(
    String text,
    String query,
    TextStyle baseStyle,
  ) {
    if (query.isEmpty) {
      return Text(text, style: baseStyle);
    }

    final lowerText = text.toLowerCase();
    final matchStart = lowerText.indexOf(query);

    if (matchStart < 0) {
      return Text(text, style: baseStyle);
    }

    final matchEnd = matchStart + query.length;

    return RichText(
      text: TextSpan(
        children: [
          if (matchStart > 0)
            TextSpan(text: text.substring(0, matchStart), style: baseStyle),
          TextSpan(
            text: text.substring(matchStart, matchEnd),
            style: baseStyle.copyWith(
              color: AppColors.primary,
              backgroundColor: AppColors.primarySoft,
            ),
          ),
          if (matchEnd < text.length)
            TextSpan(text: text.substring(matchEnd), style: baseStyle),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.w,
              height: 72.h,
              decoration: BoxDecoration(
                color: AppColors.grey50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 36.sp,
                color: AppColors.grey400,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'No results found',
              style: AppTextStyle.titleMedium.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'Try searching with different keywords',
              style: AppTextStyle.bodySmall.copyWith(
                fontSize: 12.sp,
                color: AppColors.grey400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
