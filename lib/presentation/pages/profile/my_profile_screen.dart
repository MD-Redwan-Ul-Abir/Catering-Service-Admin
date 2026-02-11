import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'My Profile',
        showBackButton: true,
        actions: [
          AppBarIconButton(
            icon: Icons.edit_outlined,
            onTap: () => Get.toNamed(AppRoutes.EDIT_PROFILE),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 8.h),
            _buildProfileHeader(),
            SizedBox(height: 20.h),
            _buildSection(
              title: 'Personal Information',
              items: [
                _ProfileItem(
                  icon: Icons.person_outline_rounded,
                  label: 'Full Name',
                  value: 'John Admin',
                  color: AppColors.primary,
                ),
                _ProfileItem(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: 'admin@example.com',
                  color: AppColors.accent,
                ),
                _ProfileItem(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: '+1 234 567 8900',
                  color: AppColors.info,
                ),
                _ProfileItem(
                  icon: Icons.cake_outlined,
                  label: 'Date of Birth',
                  value: 'Jan 1, 1990',
                  color: AppColors.secondary,
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildSection(
              title: 'Address',
              items: [
                _ProfileItem(
                  icon: Icons.location_on_outlined,
                  label: 'Address',
                  value: '123 Admin Street, City, Country',
                  color: AppColors.preparing,
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _buildSection(
              title: 'Emergency Contact',
              items: [
                _ProfileItem(
                  icon: Icons.contact_phone_outlined,
                  label: 'Emergency Contact',
                  value: '+1 987 654 3210',
                  color: AppColors.error,
                ),
              ],
            ),
            SizedBox(height: 24.h),
            _buildActions(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background pattern circles
          Positioned(
            top: -20.h,
            right: -20.w,
            child: Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white.withOpacity(0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -30.h,
            left: -15.w,
            child: Container(
              width: 80.w,
              height: 80.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white.withOpacity(0.04),
              ),
            ),
          ),
          Positioned(
            top: 20.h,
            left: 40.w,
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white.withOpacity(0.03),
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 24.h),
            child: Column(
              children: [
                // Avatar
                Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.white.withOpacity(0.4),
                      width: 2.5,
                    ),
                  ),
                  child: Container(
                    width: 80.w,
                    height: 80.w,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        'JA',
                        style: AppTextStyle.headlineMedium.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 28.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                // Name
                Text(
                  'John Admin',
                  style: AppTextStyle.titleLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 20.sp,
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: 4.h),
                // Email
                Text(
                  'admin@example.com',
                  style: AppTextStyle.bodySmall.copyWith(
                    color: AppColors.white.withOpacity(0.7),
                    fontSize: 13.sp,
                  ),
                ),
                SizedBox(height: 14.h),
                // Role badge
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: AppColors.white.withOpacity(0.25),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 14.sp,
                        color: AppColors.white,
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        'Super Admin',
                        style: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 18.h),
                // Quick stats row
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 8.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Row(
                    children: [
                      _buildProfileStat(
                        value: '128',
                        label: 'Orders',
                        icon: Icons.receipt_long_rounded,
                      ),
                      _buildStatDivider(),
                      _buildProfileStat(
                        value: '24',
                        label: 'Menus',
                        icon: Icons.restaurant_menu_rounded,
                      ),
                      _buildStatDivider(),
                      _buildProfileStat(
                        value: '4.8',
                        label: 'Rating',
                        icon: Icons.star_rounded,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat({
    required String value,
    required String label,
    required IconData icon,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            size: 16.sp,
            color: AppColors.white.withOpacity(0.6),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: AppTextStyle.titleMedium.copyWith(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            label,
            style: AppTextStyle.caption.copyWith(
              fontSize: 10.sp,
              color: AppColors.white.withOpacity(0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 32.h,
      color: AppColors.white.withOpacity(0.15),
    );
  }

  Widget _buildSection({
    required String title,
    required List<_ProfileItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            title,
            style: AppTextStyle.labelMedium.copyWith(
              color: AppColors.grey600,
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
              letterSpacing: 0.5,
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.grey100, width: 1),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  if (index > 0)
                    Divider(height: 1, color: AppColors.grey100, indent: 56.w),
                  _buildInfoTile(item),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile(_ProfileItem item) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              item.icon,
              size: 18.sp,
              color: item.color,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey500,
                    fontSize: 11.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  item.value,
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: ButtonGroup(
        primaryText: 'Edit Profile',
        secondaryText: 'Change Password',
        onPrimaryPressed: () => Get.toNamed(AppRoutes.EDIT_PROFILE),
        onSecondaryPressed: () {
          Get.toNamed(AppRoutes.CHANGE_PASSWORD);
        },
      ),
    );
  }
}

class _ProfileItem {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _ProfileItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });
}
