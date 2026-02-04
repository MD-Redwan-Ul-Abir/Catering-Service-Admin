import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Forgot Password', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.lock_outline,
              size: 80.sp,
              color: AppColors.primary,
            ),
            SizedBox(height: 30.h),
            Text(
              'Recover Your Account',
              textAlign: TextAlign.center,
              style: AppTextStyle.headlineMedium,
            ),
            SizedBox(height: 20.h),
            Text(
              'Enter your email address and we\'ll send you a link to reset your password.',
              textAlign: TextAlign.center,
              style: AppTextStyle.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
            ),
            SizedBox(height: 40.h),
            TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: AppTextStyle.bodyMedium,
                prefixIcon: Icon(Icons.email, color: AppColors.onSurfaceVariant),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: AppColors.onSurfaceVariant),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: AppColors.onSurfaceVariant),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            ElevatedButton(
              onPressed: () {
                // Show success message
                Get.snackbar(
                  'Password Reset Link Sent',
                  'Check your email for instructions to reset your password.',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                'Send Reset Link',
                style: AppTextStyle.button,
              ),
            ),
            SizedBox(height: 15.h),
            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.LOGIN);
              },
              child: Text(
                'Back to Login',
                style: AppTextStyle.bodyMedium.copyWith(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}