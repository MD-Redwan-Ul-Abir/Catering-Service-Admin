import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class EditMenuScreen extends StatefulWidget {
  const EditMenuScreen({super.key});

  @override
  State<EditMenuScreen> createState() => _EditMenuScreenState();
}

class _EditMenuScreenState extends State<EditMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _prepTimeController;
  late TextEditingController _ingredientsController;
  late TextEditingController _allergensController;
  String _selectedCategory = 'Breakfast';
  bool _isAvailable = true;
  bool _isLoading = false;

  final List<String> _categories = ['Breakfast', 'Lunch', 'Dinner'];

  final List<Map<String, dynamic>> _menuData = [
    {
      'name': 'Grilled Chicken Salad',
      'category': 'Lunch',
      'price': 18.50,
      'prepTime': '25',
      'isAvailable': true,
      'description': 'Fresh greens with grilled chicken breast',
      'ingredients': 'Chicken, Lettuce, Tomato, Olive Oil, Lemon',
      'allergens': 'None',
    },
    {
      'name': 'Classic Pancakes',
      'category': 'Breakfast',
      'price': 12.00,
      'prepTime': '15',
      'isAvailable': true,
      'description': 'Fluffy pancakes with maple syrup & butter',
      'ingredients': 'Flour, Eggs, Milk, Butter, Maple Syrup',
      'allergens': 'Gluten, Dairy, Eggs',
    },
    {
      'name': 'Beef Steak Dinner',
      'category': 'Dinner',
      'price': 32.00,
      'prepTime': '40',
      'isAvailable': true,
      'description': 'Premium cut with seasonal vegetables',
      'ingredients': 'Beef Steak, Asparagus, Potato, Garlic Butter',
      'allergens': 'Dairy',
    },
    {
      'name': 'Avocado Toast',
      'category': 'Breakfast',
      'price': 10.50,
      'prepTime': '10',
      'isAvailable': false,
      'description': 'Sourdough bread with fresh avocado spread',
      'ingredients': 'Sourdough Bread, Avocado, Lime, Chili Flakes',
      'allergens': 'Gluten',
    },
    {
      'name': 'Caesar Wrap',
      'category': 'Lunch',
      'price': 14.00,
      'prepTime': '15',
      'isAvailable': true,
      'description': 'Crispy chicken with caesar dressing',
      'ingredients': 'Tortilla, Chicken, Romaine, Parmesan, Caesar Dressing',
      'allergens': 'Gluten, Dairy, Eggs',
    },
    {
      'name': 'Pasta Carbonara',
      'category': 'Dinner',
      'price': 22.00,
      'prepTime': '30',
      'isAvailable': true,
      'description': 'Creamy pasta with bacon and parmesan',
      'ingredients': 'Spaghetti, Bacon, Eggs, Parmesan, Black Pepper',
      'allergens': 'Gluten, Dairy, Eggs',
    },
  ];

  @override
  void initState() {
    super.initState();
    final int index = Get.arguments ?? 0;
    final item = index < _menuData.length ? _menuData[index] : _menuData[0];

    _nameController = TextEditingController(text: item['name'] as String);
    _descriptionController = TextEditingController(
      text: item['description'] as String,
    );
    _priceController = TextEditingController(
      text: (item['price'] as double).toStringAsFixed(2),
    );
    _prepTimeController = TextEditingController(
      text: item['prepTime'] as String,
    );
    _ingredientsController = TextEditingController(
      text: item['ingredients'] as String,
    );
    _allergensController = TextEditingController(
      text: item['allergens'] as String,
    );

    final String category = item['category'] as String;
    _selectedCategory = _categories.contains(category)
        ? category
        : _categories.first;
    _isAvailable = item['isAvailable'] as bool;
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Edit Menu Item',
        showBackButton: true,
        actions: [
          AppBarTextButton(
            text: 'Delete',
            onTap: () => _showDeleteDialog(),
            color: AppColors.error,
          ),
        ],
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

                    // Basic Info
                    _buildSectionHeader(
                      'Basic Information',
                      Icons.info_outline_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildBasicInfoCard(),
                    SizedBox(height: 24.h),

                    // Pricing
                    _buildSectionHeader(
                      'Pricing & Time',
                      Icons.attach_money_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildPricingCard(),
                    SizedBox(height: 24.h),

                    // Ingredients
                    _buildSectionHeader(
                      'Ingredients & Allergens',
                      Icons.restaurant_rounded,
                    ),
                    SizedBox(height: 14.h),
                    _buildIngredientsCard(),
                    SizedBox(height: 24.h),

                    // Availability
                    _buildAvailabilityCard(),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),
          ),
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
          'Select a new image for the menu item',
          backgroundColor: AppColors.info,
          colorText: AppColors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.all(16.w),
          borderRadius: 10.r,
        );
      },
      child: Container(
        width: double.infinity,
        height: 160.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.grey200, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.edit_rounded,
                size: 24.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Change Menu Image',
              style: AppTextStyle.titleSmall.copyWith(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Tap to upload a new image',
              style: AppTextStyle.caption.copyWith(
                fontSize: 11.sp,
                color: AppColors.grey400,
              ),
            ),
          ],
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
          CustomTextField(
            label: 'Description',
            controller: _descriptionController,
            type: TextFieldType.multiline,
            hintText: 'Describe the dish...',
            maxLines: 3,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter description';
              }
              return null;
            },
          ),
          SizedBox(height: 16.h),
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
              if (value != null) {
                setState(() => _selectedCategory = value);
              }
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
          Expanded(
            child: CustomTextField(
              label: 'Price (\$)',
              controller: _priceController,
              type: TextFieldType.decimal,
              hintText: '0.00',
              prefixIcon: Icons.attach_money_rounded,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Enter price';
                if (double.tryParse(value) == null) return 'Invalid price';
                return null;
              },
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: CustomTextField(
              label: 'Prep Time (min)',
              controller: _prepTimeController,
              type: TextFieldType.number,
              hintText: '30',
              prefixIcon: Icons.schedule_rounded,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Enter time';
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
          CustomTextField(
            label: 'Ingredients',
            controller: _ingredientsController,
            type: TextFieldType.multiline,
            hintText: 'e.g. Chicken, Lettuce, Tomato...',
            maxLines: 3,
            helperText: 'Separate ingredients with commas',
          ),
          SizedBox(height: 16.h),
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
                      ? 'Item is visible to customers'
                      : 'Item is hidden from customers',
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
            Expanded(
              child: CustomButton.outline(
                text: 'Discard',
                size: ButtonSize.large,
                onPressed: () => _showDiscardDialog(),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: CustomButton.filled(
                text: 'Save Changes',
                size: ButtonSize.large,
                icon: Icons.check_rounded,
                isLoading: _isLoading,
                onPressed: _handleSave,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      Future.delayed(Duration(seconds: 1), () {
        setState(() => _isLoading = false);
        Get.back();
        Get.snackbar(
          'Updated',
          'Menu item updated successfully',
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

  void _showDiscardDialog() {
    Get.dialog(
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
                      onPressed: () => Get.back(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      text: 'Discard',
                      variant: ButtonVariant.filled,
                      color: AppColors.warning,
                      onPressed: () {
                        Get.back();
                        Get.back();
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

  void _showDeleteDialog() {
    Get.dialog(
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
                  color: AppColors.errorSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 28.sp,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Delete Item?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'This item will be permanently removed from your menu.',
                style: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.grey500,
                  fontSize: 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              ButtonGroup.delete(
                onSecondaryPressed: () => Get.back(),
                onPrimaryPressed: () {
                  Get.back();
                  Get.back();
                  Get.snackbar(
                    'Deleted',
                    'Menu item removed successfully',
                    backgroundColor: AppColors.error,
                    colorText: AppColors.white,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: EdgeInsets.all(16.w),
                    borderRadius: 10.r,
                    duration: Duration(seconds: 2),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
