import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class EditMenuScreen extends StatelessWidget {
  const EditMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the menu ID from arguments
    final menuId = Get.arguments ?? 0;
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Edit Menu', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image upload section
              GestureDetector(
                onTap: () {
                  // Handle image selection
                  Get.snackbar('Image Upload', 'Select an image for the menu');
                },
                child: Container(
                  width: double.infinity,
                  height: 200.h,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    border: Border.all(color: AppColors.onSurfaceVariant, width: 1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.camera_alt,
                        size: 50.sp,
                        color: AppColors.onSurfaceVariant,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        'Tap to change menu image',
                        style: AppTextStyle.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Form fields
              TextField(
                decoration: InputDecoration(
                  labelText: 'Menu Name',
                  labelStyle: AppTextStyle.bodyMedium,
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
                controller: TextEditingController(text: 'Menu Item $menuId'),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                controller: TextEditingController(text: 'Delicious menu item for category'),
              ),
              SizedBox(height: 15.h),
              
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Category',
                  labelStyle: AppTextStyle.bodyMedium,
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
                value: 'Lunch', // Default value
                items: <String>['Breakfast', 'lunch', 'dinner', 'snacks']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: AppTextStyle.bodyMedium),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  // Handle category selection
                },
              ),
              SizedBox(height: 15.h),
              
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Price (\$)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                controller: TextEditingController(text: '${(menuId + 1) * 15}.00'),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Preparation Time (minutes)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                controller: TextEditingController(text: '30'),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Ingredients',
                  hintText: 'Separate ingredients with commas',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                controller: TextEditingController(text: 'Ingredient 1, Ingredient 2, Ingredient 3'),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Allergens',
                  hintText: 'Separate allergens with commas',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                controller: TextEditingController(text: 'None'),
              ),
              SizedBox(height: 30.h),
              
              SwitchListTile(
                title: Text('Available', style: AppTextStyle.titleMedium),
                value: true,
                activeColor: AppColors.primary,
                onChanged: (bool value) {
                  // Handle availability toggle
                },
              ),
              
              SizedBox(height: 30.h),
              
              ElevatedButton(
                onPressed: () {
                  // Update menu
                  Get.snackbar('Success', 'Menu updated successfully');
                  Get.back();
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
                  'Update Menu',
                  style: AppTextStyle.button,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}