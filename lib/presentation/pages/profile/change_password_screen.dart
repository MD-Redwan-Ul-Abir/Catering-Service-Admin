import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Change Password',
        showBackButton: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Info card
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: Colors.blue[100]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        'Your password must be at least 8 characters long and include uppercase, lowercase, and special characters.',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.blue[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              
              // Form fields
              CustomTextField(
                label: 'Current Password',
                type: TextFieldType.password,
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                label: 'New Password',
                type: TextFieldType.password,
              ),
              SizedBox(height: 20.h),

              CustomTextField(
                label: 'Confirm New Password',
                type: TextFieldType.password,
              ),
              SizedBox(height: 40.h),
              
              // Action button
              CustomButton.filled(
                text: 'Change Password',
                onPressed: () {
                  Get.snackbar('Password Changed', 'Your password has been updated successfully');
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}