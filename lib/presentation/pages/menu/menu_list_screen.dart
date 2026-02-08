import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_text_field.dart';

class MenuListScreen extends StatefulWidget {
  const MenuListScreen({super.key});

  @override
  State<MenuListScreen> createState() => _MenuListScreenState();
}

class _MenuListScreenState extends State<MenuListScreen> {
  int _selectedCategoryIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = ['All', 'Breakfast', 'Lunch', 'Dinner'];

  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Grilled Chicken Salad',
      'category': 'Lunch',
      'price': 18.50,
      'rating': 4.8,
      'isAvailable': true,
      'description': 'Fresh greens with grilled chicken breast',
    },
    {
      'name': 'Classic Pancakes',
      'category': 'Breakfast',
      'price': 12.00,
      'rating': 4.6,
      'isAvailable': true,
      'description': 'Fluffy pancakes with maple syrup & butter',
    },
    {
      'name': 'Beef Steak Dinner',
      'category': 'Dinner',
      'price': 32.00,
      'rating': 4.9,
      'isAvailable': true,
      'description': 'Premium cut with seasonal vegetables',
    },
    {
      'name': 'Avocado Toast',
      'category': 'Breakfast',
      'price': 10.50,
      'rating': 4.5,
      'isAvailable': false,
      'description': 'Sourdough bread with fresh avocado spread',
    },
    {
      'name': 'Caesar Wrap',
      'category': 'Lunch',
      'price': 14.00,
      'rating': 4.3,
      'isAvailable': true,
      'description': 'Crispy chicken with caesar dressing',
    },
    {
      'name': 'Pasta Carbonara',
      'category': 'Dinner',
      'price': 22.00,
      'rating': 4.7,
      'isAvailable': true,
      'description': 'Creamy pasta with bacon and parmesan',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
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

  Color _getCategoryBgColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return AppColors.breakfastLight;
      case 'lunch':
        return AppColors.lunchLight;
      case 'dinner':
        return AppColors.dinnerLight;
      default:
        return AppColors.primary50;
    }
  }

  int _getCategoryCount(String category) {
    if (category == 'All') return _menuItems.length;
    return _menuItems.where((item) => item['category'] == category).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilter(),
          _buildMealSummary(),
          Expanded(child: _buildMenuList()),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      toolbarHeight: 60.h,
      title: Text(
        'Menu',
        style: AppTextStyle.titleLarge.copyWith(
          fontSize: 22.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 16.w),
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: IconButton(
            icon: Icon(
              Icons.filter_list_rounded,
              color: AppColors.grey700,
              size: 22.sp,
            ),
            onPressed: () {},
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.h),
        child: Container(height: 1.h, color: AppColors.grey100),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 14.h),
      child: CustomTextField(
        controller: _searchController,
        type: TextFieldType.search,
        hintText: 'Search menu items...',
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.only(bottom: 14.h),
      child: SizedBox(
        height: 40.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: _categories.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            final bool isSelected = _selectedCategoryIndex == index;
            final String categoryName = _categories[index];

            return GestureDetector(
              onTap: () => setState(() => _selectedCategoryIndex = index),
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey200,
                    width: 1,
                  ),
                ),
                child: Text(
                  categoryName,
                  style: AppTextStyle.labelMedium.copyWith(
                    color: isSelected ? AppColors.white : AppColors.grey600,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMealSummary() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 4.h),
      child: Row(
        children: [
          _buildMealCount(
            'Breakfast',
            _getCategoryCount('Breakfast'),
            AppColors.breakfast,
            AppColors.breakfastLight,
            Icons.free_breakfast_rounded,
          ),
          SizedBox(width: 10.w),
          _buildMealCount(
            'Lunch',
            _getCategoryCount('Lunch'),
            AppColors.lunch,
            AppColors.lunchLight,
            Icons.lunch_dining_rounded,
          ),
          SizedBox(width: 10.w),
          _buildMealCount(
            'Dinner',
            _getCategoryCount('Dinner'),
            AppColors.dinner,
            AppColors.dinnerLight,
            Icons.dinner_dining_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildMealCount(
    String label,
    int count,
    Color color,
    Color bgColor,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.grey200, width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(icon, size: 14.sp, color: color),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$count',
                    style: AppTextStyle.titleSmall.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.sp,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    label,
                    style: AppTextStyle.caption.copyWith(
                      fontSize: 9.sp,
                      color: AppColors.grey500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList() {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 100.h),
      itemCount: _menuItems.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) => _buildMenuCard(_menuItems[index], index),
    );
  }

  Widget _buildMenuCard(Map<String, dynamic> item, int index) {
    final String name = item['name'] as String;
    final String category = item['category'] as String;
    final String description = item['description'] as String;
    final double price = item['price'] as double;
    final double rating = item['rating'] as double;
    final bool isAvailable = item['isAvailable'] as bool;
    final Color categoryColor = _getCategoryColor(category);
    final Color categoryBgColor = _getCategoryBgColor(category);

    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.grey200, width: 1),
        ),
        child: Column(
          children: [
            // Main Content
            Padding(
              padding: EdgeInsets.all(14.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Food Icon
                  Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: categoryBgColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      Icons.restaurant_rounded,
                      size: 26.sp,
                      color: categoryColor,
                    ),
                  ),
                  SizedBox(width: 14.w),

                  // Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name + Menu Button
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                name,
                                style: AppTextStyle.titleSmall.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                  color: isAvailable
                                      ? AppColors.textPrimary
                                      : AppColors.grey400,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            _buildPopupMenu(index),
                          ],
                        ),
                        SizedBox(height: 3.h),

                        // Description
                        Text(
                          description,
                          style: AppTextStyle.caption.copyWith(
                            color: AppColors.grey500,
                            fontSize: 11.sp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 10.h),

                        // Price + Rating + Availability
                        Row(
                          children: [
                            Text(
                              '\$${price.toStringAsFixed(2)}',
                              style: AppTextStyle.titleSmall.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 15.sp,
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Icon(
                              Icons.star_rounded,
                              size: 14.sp,
                              color: AppColors.warning,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              '$rating',
                              style: AppTextStyle.caption.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                                fontSize: 11.sp,
                              ),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 3.h,
                              ),
                              decoration: BoxDecoration(
                                color: isAvailable
                                    ? AppColors.success.withOpacity(0.1)
                                    : AppColors.error.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 5.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                      color: isAvailable
                                          ? AppColors.success
                                          : AppColors.error,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    isAvailable ? 'Active' : 'Inactive',
                                    style: AppTextStyle.caption.copyWith(
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w600,
                                      color: isAvailable
                                          ? AppColors.success
                                          : AppColors.error,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.grey50.withOpacity(0.7),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(14.r),
                  bottomRight: Radius.circular(14.r),
                ),
                border: Border(
                  top: BorderSide(color: AppColors.grey100, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      color: categoryBgColor,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5.w,
                          height: 5.h,
                          decoration: BoxDecoration(
                            color: categoryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          category,
                          style: AppTextStyle.caption.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: categoryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.EDIT_MENU, arguments: index);
                    },
                    borderRadius: BorderRadius.circular(6.r),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 2.h,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 13.sp,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'Edit',
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopupMenu(int index) {
    return SizedBox(
      width: 28.w,
      height: 28.h,
      child: PopupMenuButton<String>(
        padding: EdgeInsets.zero,
        icon: Icon(
          Icons.more_vert_rounded,
          size: 18.sp,
          color: AppColors.grey400,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 3,
        color: AppColors.white,
        surfaceTintColor: Colors.transparent,
        offset: Offset(0, 32.h),
        onSelected: (String result) {
          if (result == 'edit') {
            Get.toNamed(AppRoutes.EDIT_MENU, arguments: index);
          } else if (result == 'delete') {
            _showDeleteDialog(index);
          }
        },
        itemBuilder: (BuildContext context) => [
          PopupMenuItem<String>(
            value: 'edit',
            height: 42.h,
            child: Row(
              children: [
                Icon(
                  Icons.edit_outlined,
                  size: 18.sp,
                  color: AppColors.grey600,
                ),
                SizedBox(width: 10.w),
                Text(
                  'Edit',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: 'delete',
            height: 42.h,
            child: Row(
              children: [
                Icon(
                  Icons.delete_outline_rounded,
                  size: 18.sp,
                  color: AppColors.error,
                ),
                SizedBox(width: 10.w),
                Text(
                  'Delete',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 13.sp,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: () => Get.toNamed(AppRoutes.CREATE_MENU),
      backgroundColor: AppColors.primary,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
      icon: Icon(Icons.add_rounded, size: 22.sp, color: AppColors.white),
      label: Text(
        'Add Item',
        style: AppTextStyle.labelLarge.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.w600,
          fontSize: 14.sp,
        ),
      ),
    );
  }

  void _showDeleteDialog(int index) {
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
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        side: BorderSide(color: AppColors.grey200),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.grey600,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Delete',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.white,
                          fontSize: 14.sp,
                        ),
                      ),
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
}
