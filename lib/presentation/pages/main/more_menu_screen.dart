import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class MoreMenuScreen extends StatelessWidget {
  const MoreMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'More',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 20.h),
            _buildProfileHeader(),
            SizedBox(height: 24.h),
            _buildMenuSection(
              title: 'Account',
              items: [
                _MenuItem(
                  icon: Icons.person_outline_rounded,
                  title: 'My Profile',
                  subtitle: 'View and edit your profile',
                  color: AppColors.primary,
                  onTap: () => Get.toNamed(AppRoutes.MY_PROFILE),
                ),
                _MenuItem(
                  icon: Icons.business_outlined,
                  title: 'Business Profile',
                  subtitle: 'Manage business information',
                  color: AppColors.info,
                  onTap: () => Get.toNamed(AppRoutes.BUSINESS_PROFILE),
                ),
                _MenuItem(
                  icon: Icons.lock_outline_rounded,
                  title: 'Change Password',
                  subtitle: 'Update your password',
                  color: AppColors.secondary,
                  onTap: () => Get.toNamed(AppRoutes.CHANGE_PASSWORD),
                ),
                _MenuItem(
                  icon: Icons.notifications_outlined,
                  title: 'Notification Settings',
                  subtitle: 'Manage notification preferences',
                  color: AppColors.warning,
                  onTap: () => Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildMenuSection(
              title: 'Orders & Payments',
              items: [
                _MenuItem(
                  icon: Icons.payment_outlined,
                  title: 'Pending Payments',
                  subtitle: 'View outstanding payments',
                  color: AppColors.error,
                  badgeCount: 3,
                  onTap: () => Get.toNamed(AppRoutes.PENDING_PAYMENTS),
                ),
                _MenuItem(
                  icon: Icons.bar_chart_rounded,
                  title: 'Analytics & Reports',
                  subtitle: 'View performance metrics',
                  color: AppColors.accent,
                  onTap: () => Get.toNamed(AppRoutes.ANALYTICS),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildMenuSection(
              title: 'Admin Tools',
              superAdminOnly: true,
              items: [
                _MenuItem(
                  icon: Icons.people_outline_rounded,
                  title: 'Manage Sub Admins',
                  subtitle: 'Add or manage sub admin accounts',
                  color: AppColors.preparing,
                  onTap: () => Get.toNamed(AppRoutes.SUB_ADMINS),
                ),
                _MenuItem(
                  icon: Icons.swap_horiz_rounded,
                  title: 'Transfer Ownership',
                  subtitle: 'Transfer super admin rights',
                  color: AppColors.error,
                  onTap: () => Get.toNamed(AppRoutes.CHANGE_OWNERSHIP),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildMenuSection(
              title: 'Support',
              items: [
                _MenuItem(
                  icon: Icons.help_outline_rounded,
                  title: 'Help Center',
                  subtitle: 'FAQs and user guide',
                  color: AppColors.info,
                  onTap: () {
                    Get.snackbar(
                      'Help Center',
                      'Help center coming soon',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),
                _MenuItem(
                  icon: Icons.info_outline_rounded,
                  title: 'About App',
                  subtitle: 'Version 1.0.0',
                  color: AppColors.grey,
                  onTap: () => _showAboutDialog(),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            _buildLogoutButton(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Icon(
              Icons.person_rounded,
              size: 32.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Admin',
                  style: AppTextStyle.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'admin@example.com',
                  style: AppTextStyle.bodySmall.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
                SizedBox(height: 6.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    'Super Admin',
                    style: AppTextStyle.labelSmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16.sp,
            color: AppColors.grey400,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<_MenuItem> items,
    bool superAdminOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              Text(
                title,
                style: AppTextStyle.labelMedium.copyWith(
                  color: AppColors.grey600,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.sp,
                  letterSpacing: 0.5,
                ),
              ),
              if (superAdminOnly) ...[
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6.w,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warningSoft,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    'Super Admin',
                    style: AppTextStyle.labelSmall.copyWith(
                      color: AppColors.warning,
                      fontWeight: FontWeight.w600,
                      fontSize: 9.sp,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.grey200, width: 1),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  if (index > 0)
                    Divider(
                      height: 1,
                      color: AppColors.grey100,
                      indent: 56.w,
                    ),
                  _buildMenuTile(item),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuTile(_MenuItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              Container(
                width: 36.w,
                height: 36.h,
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
                    Text(
                      item.title,
                      style: AppTextStyle.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      item.subtitle,
                      style: AppTextStyle.caption.copyWith(
                        color: AppColors.grey500,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.badgeCount != null && item.badgeCount! > 0)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '${item.badgeCount}',
                    style: AppTextStyle.labelSmall.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              SizedBox(width: 8.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.sp,
                color: AppColors.grey400,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showLogoutDialog(),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            decoration: BoxDecoration(
              color: AppColors.errorSoft,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.error.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.logout_rounded,
                  size: 20.sp,
                  color: AppColors.error,
                ),
                SizedBox(width: 10.w),
                Text(
                  'Logout',
                  style: AppTextStyle.titleSmall.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    Get.defaultDialog(
      title: 'Logout',
      titleStyle: AppTextStyle.titleMedium.copyWith(
        fontWeight: FontWeight.w700,
      ),
      middleText: 'Are you sure you want to logout?',
      middleTextStyle: AppTextStyle.bodyMedium.copyWith(
        color: AppColors.grey600,
      ),
      textConfirm: 'Logout',
      textCancel: 'Cancel',
      confirmTextColor: AppColors.white,
      buttonColor: AppColors.error,
      cancelTextColor: AppColors.grey600,
      onConfirm: () {
        Get.offAllNamed(AppRoutes.LOGIN);
      },
    );
  }

  void _showAboutDialog() {
    Get.defaultDialog(
      title: 'About App',
      titleStyle: AppTextStyle.titleMedium.copyWith(
        fontWeight: FontWeight.w700,
      ),
      content: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(
              Icons.restaurant_rounded,
              size: 32.sp,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Catering Service Admin',
            style: AppTextStyle.titleSmall.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Version 1.0.0',
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Manage your catering business\nwith ease and efficiency.',
            textAlign: TextAlign.center,
            style: AppTextStyle.caption.copyWith(
              color: AppColors.grey500,
            ),
          ),
        ],
      ),
      textConfirm: 'Close',
      confirmTextColor: AppColors.white,
      buttonColor: AppColors.primary,
      onConfirm: () => Get.back(),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final int? badgeCount;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.badgeCount,
    required this.onTap,
  });
}
