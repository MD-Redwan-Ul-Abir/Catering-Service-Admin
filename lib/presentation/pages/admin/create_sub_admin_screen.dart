import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_switch.dart';

class CreateSubAdminScreen extends StatefulWidget {
  const CreateSubAdminScreen({super.key});

  @override
  State<CreateSubAdminScreen> createState() => _CreateSubAdminScreenState();
}

class _CreateSubAdminScreenState extends State<CreateSubAdminScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _pickedImagePath;

  // Permissions
  bool _canCreateMenu = false;
  bool _canEditMenu = false;
  bool _canDeleteMenu = false;
  bool _canManageOrders = false;
  bool _canViewPayments = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final source = await _showImageSourceDialog();
    if (source == null) return;

    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (picked != null) {
      setState(() => _pickedImagePath = picked.path);
    }
  }

  Future<ImageSource?> _showImageSourceDialog() async {
    return await Get.dialog<ImageSource>(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Profile Photo',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 20.h),
              Row(
                children: [
                  Expanded(
                    child: _buildSourceOption(
                      icon: Icons.camera_alt_rounded,
                      label: 'Camera',
                      color: AppColors.primary,
                      onTap: () => Get.back(result: ImageSource.camera),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: _buildSourceOption(
                      icon: Icons.photo_library_rounded,
                      label: 'Gallery',
                      color: AppColors.accent,
                      onTap: () => Get.back(result: ImageSource.gallery),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  'Cancel',
                  style: AppTextStyle.labelMedium.copyWith(
                    color: AppColors.grey500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSourceOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: color.withOpacity(0.15), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32.sp, color: color),
            SizedBox(height: 8.h),
            Text(
              label,
              style: AppTextStyle.labelMedium.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onCreate() {
    if (!_formKey.currentState!.validate()) return;

    Get.snackbar(
      'Created',
      'Sub admin created successfully',
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(16.w),
      borderRadius: 10.r,
      duration: Duration(seconds: 2),
    );

    Future.delayed(Duration(seconds: 1), () => Get.back());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Create Sub Admin',
        showBackButton: true,
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8.h),
                    _buildAvatarSection(),
                    SizedBox(height: 6.h),
                    _buildBasicInfoSection(),
                    SizedBox(height: 6.h),
                    _buildPermissionsSection(),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  // ==================== AVATAR ====================
  Widget _buildAvatarSection() {
    return Container(
      color: AppColors.white,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        children: [
          GestureDetector(
            onTap: _pickImage,
            child: Stack(
              children: [
                Container(
                  width: 88.w,
                  height: 88.w,
                  decoration: BoxDecoration(
                    color: AppColors.grey100,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.grey200,
                      width: 2.5,
                    ),
                    image: _pickedImagePath != null
                        ? DecorationImage(
                            image: AssetImage(_pickedImagePath!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _pickedImagePath == null
                      ? Icon(
                          Icons.person_rounded,
                          size: 40.sp,
                          color: AppColors.grey400,
                        )
                      : null,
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
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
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
          SizedBox(height: 10.h),
          Text(
            'Add profile photo',
            style: AppTextStyle.bodySmall.copyWith(
              fontSize: 12.sp,
              color: AppColors.grey400,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BASIC INFO ====================
  Widget _buildBasicInfoSection() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.person_outline_rounded,
                  size: 18.sp, color: AppColors.primary),
              SizedBox(width: 8.w),
              Text(
                'Basic Information',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            label: 'Full Name',
            controller: _nameController,
            type: TextFieldType.name,
            hintText: 'Enter full name',
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter the name';
              }
              if (value.trim().length < 2) {
                return 'Name must be at least 2 characters';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            label: 'Email Address',
            controller: _emailController,
            type: TextFieldType.email,
            hintText: 'Enter email address',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter an email';
              }
              if (!GetUtils.isEmail(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            label: 'Phone Number',
            controller: _phoneController,
            type: TextFieldType.phone,
            hintText: 'Enter phone number',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a phone number';
              }
              if (value.length < 7) {
                return 'Please enter a valid phone number';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
          CustomTextField(
            label: 'Password',
            controller: _passwordController,
            type: TextFieldType.password,
            hintText: 'Create a password',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a password';
              }
              if (value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // ==================== PERMISSIONS ====================
  Widget _buildPermissionsSection() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.security_rounded,
                  size: 18.sp, color: AppColors.primary),
              SizedBox(width: 8.w),
              Text(
                'Permissions',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: _toggleAllPermissions,
                child: Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _allEnabled
                        ? AppColors.primarySoft
                        : AppColors.grey50,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    _allEnabled ? 'Deselect All' : 'Select All',
                    style: AppTextStyle.caption.copyWith(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: _allEnabled
                          ? AppColors.primary
                          : AppColors.grey500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildPermissionTile(
            icon: Icons.add_circle_outline_rounded,
            title: 'Create Menu',
            subtitle: 'Allow creating new menu items',
            color: AppColors.primary,
            value: _canCreateMenu,
            onChanged: (v) => setState(() => _canCreateMenu = v),
          ),
          _buildPermissionDivider(),
          _buildPermissionTile(
            icon: Icons.edit_outlined,
            title: 'Edit Menu',
            subtitle: 'Allow editing existing menu items',
            color: AppColors.info,
            value: _canEditMenu,
            onChanged: (v) => setState(() => _canEditMenu = v),
          ),
          _buildPermissionDivider(),
          _buildPermissionTile(
            icon: Icons.delete_outline_rounded,
            title: 'Delete Menu',
            subtitle: 'Allow deleting menu items',
            color: AppColors.error,
            value: _canDeleteMenu,
            onChanged: (v) => setState(() => _canDeleteMenu = v),
          ),
          _buildPermissionDivider(),
          _buildPermissionTile(
            icon: Icons.receipt_long_outlined,
            title: 'Manage Orders',
            subtitle: 'Allow updating order status',
            color: AppColors.warning,
            value: _canManageOrders,
            onChanged: (v) => setState(() => _canManageOrders = v),
          ),
          _buildPermissionDivider(),
          _buildPermissionTile(
            icon: Icons.payment_rounded,
            title: 'View Payments',
            subtitle: 'Allow viewing payment information',
            color: AppColors.success,
            value: _canViewPayments,
            onChanged: (v) => setState(() => _canViewPayments = v),
          ),
          _buildPermissionDivider(),
          _buildPermissionTile(
            icon: Icons.person_add_outlined,
            title: 'Create Sub Admin',
            subtitle: 'Super Admin only',
            color: AppColors.grey,
            value: false,
            onChanged: null,
          ),
          _buildPermissionDivider(),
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

  bool get _allEnabled =>
      _canCreateMenu &&
      _canEditMenu &&
      _canDeleteMenu &&
      _canManageOrders &&
      _canViewPayments;

  void _toggleAllPermissions() {
    final newValue = !_allEnabled;
    setState(() {
      _canCreateMenu = newValue;
      _canEditMenu = newValue;
      _canDeleteMenu = newValue;
      _canManageOrders = newValue;
      _canViewPayments = newValue;
    });
  }

  Widget _buildPermissionDivider() {
    return Divider(height: 1, color: AppColors.grey100, indent: 50.w);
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
      padding: EdgeInsets.symmetric(vertical: 10.h),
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
                    color:
                        isDisabled ? AppColors.grey400 : AppColors.textPrimary,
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
          if (isDisabled)
            Padding(
              padding: EdgeInsets.only(right: 4.w),
              child: Icon(
                Icons.lock_outline_rounded,
                size: 16.sp,
                color: AppColors.grey300,
              ),
            )
          else
            CustomSwitch(
              value: value,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }

  // ==================== BOTTOM BAR ====================
  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.grey100, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: CustomButton.filled(
          text: 'Create Sub Admin',
          size: ButtonSize.large,
          icon: Icons.person_add_rounded,
          onPressed: _onCreate,
        ),
      ),
    );
  }
}
