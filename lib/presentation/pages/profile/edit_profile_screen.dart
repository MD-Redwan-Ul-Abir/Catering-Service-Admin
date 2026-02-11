import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController(text: 'John Admin');
  final _emailController = TextEditingController(text: 'admin@example.com');
  final _phoneController = TextEditingController(text: '1234567890');
  final _addressController =
      TextEditingController(text: '123 Admin Street, City, Country');
  final _emergencyController = TextEditingController(text: '9876543210');

  String? _pickedImagePath;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onChanged);
    _phoneController.addListener(_onChanged);
    _addressController.addListener(_onChanged);
    _emergencyController.addListener(_onChanged);
  }

  void _onChanged() {
    if (!_hasChanges) setState(() => _hasChanges = true);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _emergencyController.dispose();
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
      setState(() {
        _pickedImagePath = picked.path;
        _hasChanges = true;
      });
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
                'Change Profile Photo',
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

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    Get.snackbar(
      'Profile Updated',
      'Your profile has been updated successfully',
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(16.w),
      borderRadius: 10.r,
      duration: Duration(seconds: 2),
    );

    Future.delayed(Duration(seconds: 1), () => Get.back());
  }

  Future<bool> _onWillPop() async {
    if (!_hasChanges) return true;

    final result = await Get.dialog<bool>(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.warningSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 28.sp,
                  color: AppColors.warning,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Discard Changes?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'You have unsaved changes. Are you sure you want to go back?',
                style: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.grey500,
                  fontSize: 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton.outline(
                      text: 'Keep Editing',
                      size: ButtonSize.medium,
                      onPressed: () => Get.back(result: false),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton.danger(
                      text: 'Discard',
                      size: ButtonSize.medium,
                      onPressed: () => Get.back(result: true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasChanges,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundSecondary,
        appBar: CustomAppBar(
          title: 'Edit Profile',
          showBackButton: true,
          onBackPressed: () async {
            if (!_hasChanges) {
              Get.back();
              return;
            }
            final shouldPop = await _onWillPop();
            if (shouldPop) Get.back();
          },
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
                      _buildPersonalInfoSection(),
                      SizedBox(height: 6.h),
                      _buildAddressSection(),
                      SizedBox(height: 6.h),
                      _buildEmergencySection(),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
              _buildBottomBar(),
            ],
          ),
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
                  width: 96.w,
                  height: 96.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.2),
                      width: 3,
                    ),
                    image: _pickedImagePath != null
                        ? DecorationImage(
                            image: AssetImage(_pickedImagePath!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: _pickedImagePath == null
                      ? Center(
                          child: Text(
                            'JA',
                            style: AppTextStyle.headlineMedium.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 30.sp,
                            ),
                          ),
                        )
                      : null,
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 32.w,
                    height: 32.w,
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
                      size: 15.sp,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'Tap to change photo',
            style: AppTextStyle.bodySmall.copyWith(
              fontSize: 12.sp,
              color: AppColors.grey400,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== PERSONAL INFO ====================
  Widget _buildPersonalInfoSection() {
    return _buildFormSection(
      title: 'Personal Information',
      icon: Icons.person_outline_rounded,
      children: [
        CustomTextField(
          label: 'Full Name',
          controller: _nameController,
          type: TextFieldType.name,
          hintText: 'Enter your full name',
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your name';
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
          enabled: false,
          helperText: 'Email cannot be changed',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          label: 'Phone Number',
          controller: _phoneController,
          type: TextFieldType.phone,
          hintText: 'Enter your phone number',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your phone number';
            }
            if (value.length < 7) {
              return 'Please enter a valid phone number';
            }
            return null;
          },
        ),
      ],
    );
  }

  // ==================== ADDRESS ====================
  Widget _buildAddressSection() {
    return _buildFormSection(
      title: 'Address',
      icon: Icons.location_on_outlined,
      children: [
        CustomTextField(
          label: 'Full Address',
          controller: _addressController,
          type: TextFieldType.multiline,
          hintText: 'Enter your address',
          maxLines: 3,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your address';
            }
            return null;
          },
        ),
      ],
    );
  }

  // ==================== EMERGENCY CONTACT ====================
  Widget _buildEmergencySection() {
    return _buildFormSection(
      title: 'Emergency Contact',
      icon: Icons.contact_phone_outlined,
      children: [
        CustomTextField(
          label: 'Emergency Phone Number',
          controller: _emergencyController,
          type: TextFieldType.phone,
          hintText: 'Enter emergency contact number',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter an emergency contact';
            }
            if (value.length < 7) {
              return 'Please enter a valid phone number';
            }
            return null;
          },
        ),
      ],
    );
  }

  // ==================== FORM SECTION WRAPPER ====================
  Widget _buildFormSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18.sp, color: AppColors.primary),
              SizedBox(width: 8.w),
              Text(
                title,
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ...children,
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
          text: 'Save Changes',
          size: ButtonSize.large,
          icon: Icons.check_rounded,
          isDisabled: !_hasChanges,
          onPressed: _hasChanges ? _onSave : null,
        ),
      ),
    );
  }
}
