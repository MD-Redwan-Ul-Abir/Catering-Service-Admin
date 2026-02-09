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
            onTap: () {
              Get.snackbar('Edit Profile', 'Edit profile functionality',
                  snackPosition: SnackPosition.BOTTOM);
            },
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
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey100, width: 1),
      ),
      child: Column(
        children: [
          // Avatar
          GestureDetector(
            onTap: () {
              Get.snackbar('Change Photo', 'Select a new profile photo',
                  snackPosition: SnackPosition.BOTTOM);
            },
            child: Stack(
              children: [
                Container(
                  width: 88.w,
                  height: 88.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'JA',
                      style: AppTextStyle.headlineMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 28.sp,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 2.5),
                    ),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      size: 14.sp,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'John Admin',
            style: AppTextStyle.titleLarge.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 20.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'admin@example.com',
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey500,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              'Super Admin',
              style: AppTextStyle.labelSmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 11.sp,
              ),
            ),
          ),
        ],
      ),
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
        onPrimaryPressed: () {
          Get.snackbar('Edit Profile', 'Edit profile functionality',
              snackPosition: SnackPosition.BOTTOM);
        },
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
