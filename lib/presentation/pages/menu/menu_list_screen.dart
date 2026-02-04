import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class MenuListScreen extends StatelessWidget {
  const MenuListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Menu Items', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: AppColors.onPrimary),
            onPressed: () {
              Get.toNamed(AppRoutes.CREATE_MENU);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search menus...',
                hintStyle: AppTextStyle.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
                prefixIcon: Icon(Icons.search, color: AppColors.onSurfaceVariant),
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
            SizedBox(height: 20.h),
            
            // Category filter chips
            Wrap(
              spacing: 8.w,
              children: [
                ChoiceChip(
                  label: Text('All', style: AppTextStyle.bodySmall),
                  selected: true,
                  selectedColor: AppColors.primary,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: Text('Breakfast', style: AppTextStyle.bodySmall),
                  selected: false,
                  selectedColor: AppColors.breakfast,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: Text('Lunch', style: AppTextStyle.bodySmall),
                  selected: false,
                  selectedColor: AppColors.lunch,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: Text('Dinner', style: AppTextStyle.bodySmall),
                  selected: false,
                  selectedColor: AppColors.dinner,
                  onSelected: (_) {},
                ),
                ChoiceChip(
                  label: Text('Snacks', style: AppTextStyle.bodySmall),
                  selected: false,
                  selectedColor: AppColors.snacks,
                  onSelected: (_) {},
                ),
              ],
            ),
            SizedBox(height: 20.h),
            
            // Menu list
            Expanded(
              child: ListView.separated(
                itemCount: 8,
                separatorBuilder: (context, index) => SizedBox(height: 15.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(Icons.restaurant_menu, color: AppColors.onSurfaceVariant),
                      ),
                      title: Text('Menu Item ${index + 1}', style: AppTextStyle.titleSmall),
                      subtitle: Text('\$${(index + 1) * 15}.00 • Category ${(index % 4 == 0) ? 'Breakfast' : (index % 4 == 1) ? 'Lunch' : (index % 4 == 2) ? 'Dinner' : 'Snacks'}',
                        style: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                      trailing: PopupMenuButton<String>(
                        onSelected: (String result) {
                          if (result == 'edit') {
                            Get.toNamed(AppRoutes.EDIT_MENU, arguments: index);
                          } else if (result == 'delete') {
                            _showDeleteDialog(index);
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: 'edit',
                            child: Text('Edit', style: AppTextStyle.bodyMedium),
                          ),
                          PopupMenuItem<String>(
                            value: 'delete',
                            child: Text('Delete', style: AppTextStyle.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(int index) {
    Get.defaultDialog(
      title: "Confirm Delete",
      middleText: "Are you sure you want to delete this menu item?",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      onCancel: () {
        Get.back();
      },
      onConfirm: () {
        // Perform delete operation
        Get.snackbar('Deleted', 'Menu item deleted successfully');
        Get.back();
      },
    );
  }
}