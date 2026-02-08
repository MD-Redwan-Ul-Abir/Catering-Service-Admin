import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class CreateMenuScreen extends StatefulWidget {
  const CreateMenuScreen({super.key});

  @override
  State<CreateMenuScreen> createState() => _CreateMenuScreenState();
}

class _CreateMenuScreenState extends State<CreateMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _prepTimeController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _allergensController = TextEditingController();
  String? _selectedCategory;
  bool _isAvailable = true;
  bool _isLoading = false;

  final List<String> _categories = ['Breakfast', 'Lunch', 'Dinner'];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _prepTimeController.dispose();
    _ingredientsController.dispose();
    _allergensController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Create Menu Item',
        showBackButton: true,
        actions: [AppBarTextButton(text: 'Reset', onTap: _resetForm)],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Upload
                    _buildImageUpload(),
                    SizedBox(height: 24.h),

                    // Basic Info Section
                    _buildSectionHeader(
                      'Basic Information',
                      Icons.info_outline_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildBasicInfoCard(),
                    SizedBox(height: 24.h),

                    // Pricing Section
                    _buildSectionHeader(
                      'Pricing & Time',
                      Icons.attach_money_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildPricingCard(),
                    SizedBox(height: 24.h),

                    // Ingredients Section
                    _buildSectionHeader(
                      'Ingredients & Allergens',
                      Icons.restaurant_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildIngredientsCard(),
                    SizedBox(height: 24.h),

                    // Availability Section
                    _buildAvailabilityCard(),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Action Bar
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: AppColors.primary),
        SizedBox(width: 8.w),
        Text(
          title,
          style: AppTextStyle.titleSmall.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildImageUpload() {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          'Image Upload',
          'Select an image for the menu item',
          backgroundColor: AppColors.info,
          colorText: AppColors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16.w),
          borderRadius: 10.r,
        );
      },
      child: Container(
        width: double.infinity,
        height: 180.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: AppColors.grey200,
            width: 1.5,
            style: BorderStyle.solid,
          ),
        ),
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: AppColors.grey300,
            borderRadius: 16.r,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(
                  Icons.add_a_photo_outlined,
                  size: 26.sp,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'Upload Menu Image',
                style: AppTextStyle.titleSmall.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'JPG, PNG up to 5MB',
                style: AppTextStyle.caption.copyWith(
                  fontSize: 11.sp,
                  color: AppColors.grey400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfoCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        children: [
          // Item Name
          CustomTextField(
            label: 'Item Name',
            controller: _nameController,
            type: TextFieldType.name,
            hintText: 'e.g. Grilled Chicken Salad',
            prefixIcon: Icons.restaurant_menu_rounded,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter item name';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),

          // Description
          CustomTextField(
            label: 'Description',
            controller: _descriptionController,
            type: TextFieldType.multiline,
            hintText: 'Describe the dish, its flavors and presentation...',
            maxLines: 3,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter description';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),

          // Category Dropdown
          _buildCategoryDropdown(),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: AppTextStyle.labelLarge.copyWith(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.grey200, width: 1),
          ),
          child: DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 2.h),
            ),
            hint: Text(
              'Select category',
              style: AppTextStyle.bodyMedium.copyWith(
                color: AppColors.grey400,
                fontSize: 14.sp,
              ),
            ),
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.grey400,
              size: 20.sp,
            ),
            dropdownColor: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            style: AppTextStyle.bodyMedium.copyWith(
              color: AppColors.textPrimary,
              fontSize: 14.sp,
            ),
            items: _categories.map((String category) {
              return DropdownMenuItem<String>(
                value: category,
                child: Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: _getCategoryColor(category),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      category,
                      style: AppTextStyle.bodyMedium.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (String? value) {
              setState(() => _selectedCategory = value);
            },
            validator: (value) {
              if (value == null) return 'Please select a category';
              return null;
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPricingCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price
          Expanded(
            child: CustomTextField(
              label: 'Price (\$)',
              controller: _priceController,
              type: TextFieldType.decimal,
              hintText: '0.00',
              prefixIcon: Icons.attach_money_rounded,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter price';
                }
                if (double.tryParse(value) == null) {
                  return 'Invalid price';
                }
                return null;
              },
            ),
          ),
          SizedBox(width: 14.w),

          // Prep Time
          Expanded(
            child: CustomTextField(
              label: 'Prep Time (min)',
              controller: _prepTimeController,
              type: TextFieldType.number,
              hintText: '30',
              prefixIcon: Icons.schedule_rounded,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter time';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        children: [
          // Ingredients
          CustomTextField(
            label: 'Ingredients',
            controller: _ingredientsController,
            type: TextFieldType.multiline,
            hintText: 'e.g. Chicken, Lettuce, Tomato, Olive Oil...',
            maxLines: 3,
            helperText: 'Separate ingredients with commas',
          ),
          SizedBox(height: 16.h),

          // Allergens
          CustomTextField(
            label: 'Allergens',
            controller: _allergensController,
            type: TextFieldType.multiline,
            hintText: 'e.g. Nuts, Dairy, Gluten...',
            maxLines: 2,
            helperText: 'Separate allergens with commas',
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: _isAvailable
                  ? AppColors.success.withOpacity(0.1)
                  : AppColors.grey100,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              _isAvailable
                  ? Icons.check_circle_outline_rounded
                  : Icons.pause_circle_outline_rounded,
              size: 22.sp,
              color: _isAvailable ? AppColors.success : AppColors.grey400,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Availability',
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  _isAvailable
                      ? 'Item will be visible to customers'
                      : 'Item will be hidden from customers',
                  style: AppTextStyle.caption.copyWith(
                    color: _isAvailable ? AppColors.success : AppColors.grey400,
                    fontSize: 11.sp,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _isAvailable,
            onChanged: (value) => setState(() => _isAvailable = value),
            activeColor: AppColors.success,
            activeTrackColor: AppColors.success.withOpacity(0.3),
            inactiveThumbColor: AppColors.grey400,
            inactiveTrackColor: AppColors.grey200,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey200, width: 1)),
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
        child: Row(
          children: [
            // Save as Draft
            Expanded(
              child: CustomButton.outline(
                text: 'Save Draft',
                size: ButtonSize.large,
                icon: Icons.save_outlined,
                onPressed: () {
                  Get.back();
                  Get.snackbar(
                    'Saved',
                    'Menu item saved as draft',
                    backgroundColor: AppColors.info,
                    colorText: AppColors.white,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: EdgeInsets.all(16.w),
                    borderRadius: 10.r,
                    duration: Duration(seconds: 2),
                  );
                },
              ),
            ),
            SizedBox(width: 12.w),

            // Publish
            Expanded(
              child: CustomButton.filled(
                text: 'Publish',
                size: ButtonSize.large,
                icon: Icons.check_rounded,
                isLoading: _isLoading,
                onPressed: _handleSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      Future.delayed(Duration(seconds: 1), () {
        setState(() => _isLoading = false);
        Get.back();
        Get.snackbar(
          'Published',
          'Menu item created successfully',
          backgroundColor: AppColors.success,
          colorText: AppColors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16.w),
          borderRadius: 10.r,
          icon: Icon(Icons.check_circle_rounded, color: AppColors.white),
          duration: Duration(seconds: 2),
        );
      });
    }
  }

  void _resetForm() {
    _nameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _prepTimeController.clear();
    _ingredientsController.clear();
    _allergensController.clear();
    setState(() {
      _selectedCategory = null;
      _isAvailable = true;
    });
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return AppColors.breakfast;
      case 'lunch':
        return AppColors.lunch;
      case 'dinner':
        return AppColors.dinner;
      default:
        return AppColors.primary;
    }
  }
}

// Dashed border painter for image upload area
class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double borderRadius;

  _DashedBorderPainter({required this.color, required this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

    const dashWidth = 8.0;
    const dashSpace = 5.0;

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0;
      while (distance < metric.length) {
        final end = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(
            distance,
            end > metric.length ? metric.length : end,
          ),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
