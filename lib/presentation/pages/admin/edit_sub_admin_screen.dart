import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class EditSubAdminScreen extends StatefulWidget {
  const EditSubAdminScreen({super.key});

  @override
  State<EditSubAdminScreen> createState() => _EditSubAdminScreenState();
}

class _EditSubAdminScreenState extends State<EditSubAdminScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  bool _isActive = true;

  // Permissions
  bool _canCreateMenu = true;
  bool _canEditMenu = true;
  bool _canDeleteMenu = false;
  bool _canManageOrders = true;
  bool _canViewPayments = true;

  @override
  void initState() {
    super.initState();
    final index = Get.arguments ?? 0;
    _nameController = TextEditingController(text: 'Sub Admin ${index + 1}');
    _emailController =
        TextEditingController(text: 'admin${index + 1}@example.com');
    _phoneController = TextEditingController(text: '+1 234 567 890$index');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.textPrimary,
            size: 20.sp,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Edit Sub Admin',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => _showDeleteDialog(),
            child: Text(
              'Delete',
              style: AppTextStyle.bodyMedium.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            // Profile section
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(40.r),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 40.sp,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TextButton(
                    onPressed: () {
                      Get.snackbar(
                        'Change Photo',
                        'Select a new profile photo',
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    child: Text(
                      'Change Photo',
                      style: AppTextStyle.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Account Status
            _buildSectionHeader('Account Status'),
            SizedBox(height: 8.h),
            _buildStatusCard(),
            SizedBox(height: 20.h),

            // Basic Information
            _buildSectionHeader('Basic Information'),
            SizedBox(height: 8.h),
            _buildInfoCard(),
            SizedBox(height: 20.h),

            // Permissions
            _buildSectionHeader('Permissions'),
            SizedBox(height: 8.h),
            _buildPermissionsCard(),
            SizedBox(height: 24.h),

            // Save button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: ElevatedButton(
                onPressed: _handleSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  minimumSize: Size(double.infinity, 50.h),
                ),
                child: Text(
                  'Save Changes',
                  style: AppTextStyle.buttonLarge.copyWith(
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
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
    );
  }

  Widget _buildStatusCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: _isActive
                  ? AppColors.success.withOpacity(0.1)
                  : AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              _isActive
                  ? Icons.check_circle_outline_rounded
                  : Icons.block_rounded,
              size: 22.sp,
              color: _isActive ? AppColors.success : AppColors.error,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isActive ? 'Active' : 'Deactivated',
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.sp,
                    color: _isActive ? AppColors.success : AppColors.error,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  _isActive
                      ? 'This admin can access the app'
                      : 'This admin cannot access the app',
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey500,
                    fontSize: 11.sp,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: _isActive,
            onChanged: (v) => setState(() => _isActive = v),
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        children: [
          _buildTextField(
            label: 'Full Name',
            controller: _nameController,
            icon: Icons.person_outline_rounded,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            label: 'Email',
            controller: _emailController,
            icon: Icons.email_outlined,
            enabled: false,
          ),
          SizedBox(height: 16.h),
          _buildTextField(
            label: 'Phone',
            controller: _phoneController,
            icon: Icons.phone_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool enabled = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.labelSmall.copyWith(
            color: AppColors.grey600,
            fontWeight: FontWeight.w600,
            fontSize: 12.sp,
          ),
        ),
        SizedBox(height: 6.h),
        TextField(
          controller: controller,
          enabled: enabled,
          style: AppTextStyle.bodyMedium.copyWith(
            color: enabled ? AppColors.textPrimary : AppColors.grey500,
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.grey500, size: 20.sp),
            filled: true,
            fillColor: enabled ? AppColors.white : AppColors.grey50,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.grey200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.grey200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.primary, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: AppColors.grey200),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPermissionsCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        children: [
          _buildPermissionTile(
            icon: Icons.add_circle_outline_rounded,
            title: 'Create Menu',
            subtitle: 'Allow creating new menu items',
            color: AppColors.primary,
            value: _canCreateMenu,
            onChanged: (v) => setState(() => _canCreateMenu = v),
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.edit_outlined,
            title: 'Edit Menu',
            subtitle: 'Allow editing existing menu items',
            color: AppColors.info,
            value: _canEditMenu,
            onChanged: (v) => setState(() => _canEditMenu = v),
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.delete_outline_rounded,
            title: 'Delete Menu',
            subtitle: 'Allow deleting menu items',
            color: AppColors.error,
            value: _canDeleteMenu,
            onChanged: (v) => setState(() => _canDeleteMenu = v),
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.receipt_long_outlined,
            title: 'Manage Orders',
            subtitle: 'Allow updating order status',
            color: AppColors.warning,
            value: _canManageOrders,
            onChanged: (v) => setState(() => _canManageOrders = v),
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.payment_rounded,
            title: 'View Payments',
            subtitle: 'Allow viewing payment information',
            color: AppColors.success,
            value: _canViewPayments,
            onChanged: (v) => setState(() => _canViewPayments = v),
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.person_add_outlined,
            title: 'Create Sub Admin',
            subtitle: 'Super Admin only',
            color: AppColors.grey,
            value: false,
            onChanged: null,
          ),
          Divider(height: 1, color: AppColors.grey100, indent: 56.w),
          _buildPermissionTile(
            icon: Icons.swap_horiz_rounded,
            title: 'Transfer Ownership',
            subtitle: 'Super Admin only',
            color: AppColors.grey,
            value: false,
            onChanged: null,
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required bool value,
    ValueChanged<bool>? onChanged,
  }) {
    final isDisabled = onChanged == null;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: (isDisabled ? AppColors.grey : color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: isDisabled ? AppColors.grey400 : color,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    color: isDisabled ? AppColors.grey400 : AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  subtitle,
                  style: AppTextStyle.caption.copyWith(
                    color: isDisabled ? AppColors.grey300 : AppColors.grey500,
                    fontSize: 11.sp,
                  ),
                ),
              ],
            ),
          ),
          Checkbox(
            value: value,
            onChanged: isDisabled
                ? null
                : (v) {
                    if (v != null) onChanged(v);
                  },
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSave() {
    Get.snackbar(
      'Success',
      'Sub admin updated successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
    );
    Get.back();
  }

  void _showDeleteDialog() {
    Get.defaultDialog(
      title: 'Delete Sub Admin',
      titleStyle: AppTextStyle.titleMedium.copyWith(
        fontWeight: FontWeight.w700,
      ),
      middleText:
          'Are you sure you want to delete this sub admin? This action cannot be undone.',
      middleTextStyle: AppTextStyle.bodyMedium.copyWith(
        color: AppColors.grey600,
      ),
      textConfirm: 'Delete',
      textCancel: 'Cancel',
      confirmTextColor: AppColors.white,
      buttonColor: AppColors.error,
      cancelTextColor: AppColors.grey600,
      onConfirm: () {
        Get.back();
        Get.back();
        Get.snackbar(
          'Deleted',
          'Sub admin deleted successfully',
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }
}
