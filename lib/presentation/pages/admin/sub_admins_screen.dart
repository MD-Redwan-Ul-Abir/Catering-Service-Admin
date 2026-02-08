import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class SubAdminsScreen extends StatelessWidget {
  const SubAdminsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Sub Admins', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: AppColors.onPrimary),
            onPressed: () {
              Get.toNamed(AppRoutes.CREATE_SUB_ADMIN);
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
                hintText: 'Search sub admins...',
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
            
            // Sub admins list
            Expanded(
              child: ListView.separated(
                itemCount: 4,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(25.r),
                        ),
                        child: Icon(
                          Icons.person,
                          color: AppColors.primary,
                        ),
                      ),
                      title: Text('Sub Admin ${index + 1}', style: AppTextStyle.titleSmall),
                      subtitle: Text('admin${index + 1}@example.com', style: AppTextStyle.bodySmall),
                      trailing: PopupMenuButton<String>(
                        onSelected: (String result) {
                          if (result == 'edit') {
                            Get.toNamed(AppRoutes.EDIT_SUB_ADMIN, arguments: index);
                          } else if (result == 'deactivate') {
                            _showDeactivateDialog(index);
                          } else if (result == 'delete') {
                            _showDeleteDialog(index);
                          }
                        },
                        itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                          PopupMenuItem<String>(
                            value: 'edit',
                            child: Text('Edit Permissions', style: AppTextStyle.bodyMedium),
                          ),
                          PopupMenuItem<String>(
                            value: 'deactivate',
                            child: Text('Deactivate', style: AppTextStyle.bodyMedium),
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

  void _showDeactivateDialog(int index) {
    Get.defaultDialog(
      title: "Confirm Deactivation",
      middleText: "Are you sure you want to deactivate this sub admin?",
      textConfirm: "Deactivate",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      onCancel: () {
        Get.back();
      },
      onConfirm: () {
        Get.snackbar('Deactivated', 'Sub admin deactivated successfully');
        Get.back();
      },
    );
  }

  void _showDeleteDialog(int index) {
    Get.defaultDialog(
      title: "Confirm Delete",
      middleText: "Are you sure you want to delete this sub admin? This action cannot be undone.",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onCancel: () {
        Get.back();
      },
      onConfirm: () {
        Get.snackbar('Deleted', 'Sub admin deleted successfully');
        Get.back();
      },
    );
  }
}