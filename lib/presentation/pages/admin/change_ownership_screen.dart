import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class ChangeOwnershipScreen extends StatefulWidget {
  const ChangeOwnershipScreen({super.key});

  @override
  State<ChangeOwnershipScreen> createState() => _ChangeOwnershipScreenState();
}

class _ChangeOwnershipScreenState extends State<ChangeOwnershipScreen> {
  int? _selectedAdminIndex;

  final List<Map<String, dynamic>> _admins = [
    {
      'name': 'John Anderson',
      'email': 'john.anderson@example.com',
      'role': 'Admin',
      'joinedDate': 'Jan 2024',
      'avatar': 'JA',
    },
    {
      'name': 'Sarah Mitchell',
      'email': 'sarah.mitchell@example.com',
      'role': 'Admin',
      'joinedDate': 'Feb 2024',
      'avatar': 'SM',
    },
    {
      'name': 'David Chen',
      'email': 'david.chen@example.com',
      'role': 'Admin',
      'joinedDate': 'Mar 2024',
      'avatar': 'DC',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Transfer Ownership',
        showBackButton: true,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWarningCard(),
              SizedBox(height: 24.h),
              _buildCurrentOwnerCard(),
              SizedBox(height: 28.h),
              _buildSectionHeader(),
              SizedBox(height: 12.h),
              _buildAdminsList(),
              SizedBox(height: 24.h),
              _buildTransferButton(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWarningCard() {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.warning.withOpacity(0.08),
            AppColors.warning.withOpacity(0.12),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.warning.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.warning,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  'Important Notice',
                  style: AppTextStyle.titleMedium.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Text(
            'Transferring ownership is a permanent action. You will lose super admin privileges and the selected admin will become the new owner.',
            style: AppTextStyle.bodyMedium.copyWith(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Container(
                width: 4.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.warning,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  'This action cannot be undone',
                  style: AppTextStyle.bodySmall.copyWith(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentOwnerCard() {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey100, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.04),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Owner',
            style: AppTextStyle.labelMedium.copyWith(
              fontSize: 12.sp,
              color: AppColors.textSecondary,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.2),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'SA',
                    style: AppTextStyle.titleMedium.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Super Admin',
                          style: AppTextStyle.titleMedium.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            'OWNER',
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          size: 13.sp,
                          color: AppColors.grey500,
                        ),
                        SizedBox(width: 5.w),
                        Expanded(
                          child: Text(
                            'admin@example.com',
                            style: AppTextStyle.bodySmall.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.grey600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      children: [
        Container(
          width: 3.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 10.w),
        Text(
          'Select New Owner',
          style: AppTextStyle.titleMedium.copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            '${_admins.length}',
            style: AppTextStyle.caption.copyWith(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.grey600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdminsList() {
    return Column(
      children: List.generate(
        _admins.length,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: _buildAdminCard(index),
        ),
      ),
    );
  }

  Widget _buildAdminCard(int index) {
    final admin = _admins[index];
    final bool isSelected = _selectedAdminIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAdminIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.grey100,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppColors.shadow.withOpacity(0.03),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.grey50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary.withOpacity(0.3)
                      : AppColors.grey200,
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  admin['avatar'],
                  style: AppTextStyle.titleMedium.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? AppColors.primary : AppColors.grey600,
                  ),
                ),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    admin['name'],
                    style: AppTextStyle.titleMedium.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(
                        Icons.email_outlined,
                        size: 12.sp,
                        color: AppColors.grey500,
                      ),
                      SizedBox(width: 5.w),
                      Expanded(
                        child: Text(
                          admin['email'],
                          style: AppTextStyle.bodySmall.copyWith(
                            fontSize: 12.sp,
                            color: AppColors.grey600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.grey50,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shield_outlined,
                              size: 10.sp,
                              color: AppColors.grey600,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              admin['role'],
                              style: AppTextStyle.caption.copyWith(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.grey600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.access_time_rounded,
                        size: 10.sp,
                        color: AppColors.grey400,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        'Joined ${admin['joinedDate']}',
                        style: AppTextStyle.caption.copyWith(
                          fontSize: 10.sp,
                          color: AppColors.grey500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.grey300,
                  width: 2,
                ),
                shape: BoxShape.circle,
              ),
              child: isSelected
                  ? Icon(
                      Icons.check_rounded,
                      size: 14.sp,
                      color: AppColors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransferButton() {
    return CustomButton.danger(
      text: 'Transfer Ownership',
      icon: Icons.swap_horiz_rounded,
      isDisabled: _selectedAdminIndex == null,
      onPressed: _selectedAdminIndex != null
          ? () => _showTransferConfirmationDialog()
          : null,
    );
  }

  void _showTransferConfirmationDialog() {
    if (_selectedAdminIndex == null) return;

    final selectedAdmin = _admins[_selectedAdminIndex!];

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 80.w,
                height: 80.h,
                decoration: BoxDecoration(
                  color: AppColors.errorSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.swap_horiz_rounded,
                  size: 40.sp,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 20.h),

              // Title
              Text(
                'Transfer Ownership?',
                style: AppTextStyle.headlineSmall.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),

              // Description
              Text(
                'You are about to transfer super admin privileges to:',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),

              // Selected admin info
              Container(
                padding: EdgeInsets.all(14.w),
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.grey200, width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44.w,
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Text(
                          selectedAdmin['avatar'],
                          style: AppTextStyle.titleMedium.copyWith(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedAdmin['name'],
                            style: AppTextStyle.titleMedium.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            selectedAdmin['email'],
                            style: AppTextStyle.bodySmall.copyWith(
                              fontSize: 11.sp,
                              color: AppColors.grey600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),

              // Warning message
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.errorSoft,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.warning_rounded,
                      size: 18.sp,
                      color: AppColors.error,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        'This action cannot be undone. You will lose all super admin privileges.',
                        style: AppTextStyle.bodySmall.copyWith(
                          fontSize: 11.sp,
                          color: AppColors.error,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton.outline(
                      text: 'Cancel',
                      size: ButtonSize.medium,
                      onPressed: () => Get.back(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton.danger(
                      text: 'Transfer',
                      size: ButtonSize.medium,
                      onPressed: () {
                        Get.back();
                        _performTransfer(selectedAdmin);
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _performTransfer(Map<String, dynamic> admin) {
    // Simulate transfer process
    Get.snackbar(
      'Success',
      'Ownership transferred to ${admin['name']}',
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(16.w),
      borderRadius: 12.r,
      duration: Duration(seconds: 3),
      icon: Icon(Icons.check_circle_rounded, color: AppColors.white),
    );

    // Navigate back after delay
    Future.delayed(Duration(seconds: 2), () {
      Get.back();
    });
  }
}
