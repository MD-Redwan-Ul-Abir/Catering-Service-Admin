import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class SubAdminsScreen extends StatefulWidget {
  const SubAdminsScreen({super.key});

  @override
  State<SubAdminsScreen> createState() => _SubAdminsScreenState();
}

class _SubAdminsScreenState extends State<SubAdminsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _subAdmins = [
    {
      'name': 'John Anderson',
      'email': 'john.anderson@example.com',
      'role': 'Operations Manager',
      'status': 'active',
      'permissions': ['Manage Orders', 'View Reports', 'Manage Menu'],
      'joinedDate': 'Jan 15, 2024',
      'avatar': 'JA',
      'color': AppColors.primary,
    },
    {
      'name': 'Sarah Mitchell',
      'email': 'sarah.mitchell@example.com',
      'role': 'Customer Support',
      'status': 'active',
      'permissions': ['Manage Orders', 'View Customers'],
      'joinedDate': 'Feb 3, 2024',
      'avatar': 'SM',
      'color': AppColors.secondary,
    },
    {
      'name': 'David Chen',
      'email': 'david.chen@example.com',
      'role': 'Menu Coordinator',
      'status': 'inactive',
      'permissions': ['Manage Menu', 'View Reports'],
      'joinedDate': 'Mar 10, 2024',
      'avatar': 'DC',
      'color': AppColors.info,
    },
    {
      'name': 'Emily Rodriguez',
      'email': 'emily.rodriguez@example.com',
      'role': 'Finance Manager',
      'status': 'active',
      'permissions': ['View Reports', 'Manage Payments'],
      'joinedDate': 'Apr 22, 2024',
      'avatar': 'ER',
      'color': AppColors.success,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredAdmins {
    if (_searchQuery.isEmpty) return _subAdmins;
    return _subAdmins.where((admin) {
      final name = admin['name'].toString().toLowerCase();
      final email = admin['email'].toString().toLowerCase();
      final role = admin['role'].toString().toLowerCase();
      final query = _searchQuery.toLowerCase();
      return name.contains(query) ||
          email.contains(query) ||
          role.contains(query);
    }).toList();
  }

  int get _activeCount =>
      _subAdmins.where((admin) => admin['status'] == 'active').length;
  int get _inactiveCount =>
      _subAdmins.where((admin) => admin['status'] == 'inactive').length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Sub Admins',
        style: AppBarStyle.primary,
        centerTitle: true,
        actions: [
          AppBarIconButton(
            icon: Icons.add_rounded,
            onTap: () => Get.toNamed(AppRoutes.CREATE_SUB_ADMIN),
            style: AppBarStyle.primary,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchAndStats(),
          Expanded(
            child: _filteredAdmins.isEmpty
                ? _buildEmptyState()
                : _buildAdminsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndStats() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
      child: Column(
        children: [
          // Search bar
          CustomTextField(
            controller: _searchController,
            type: TextFieldType.search,
            hintText: 'Search by name, email or role...',
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
          ),
          SizedBox(height: 16.h),

          // Stats cards
          Row(
            children: [
              _buildStatCard(
                'Total',
                '${_subAdmins.length}',
                Icons.people_rounded,
                AppColors.primary,
                AppColors.primarySoft,
              ),
              SizedBox(width: 12.w),
              _buildStatCard(
                'Active',
                '$_activeCount',
                Icons.check_circle_rounded,
                AppColors.success,
                AppColors.successSoft,
              ),
              SizedBox(width: 12.w),
              _buildStatCard(
                'Inactive',
                '$_inactiveCount',
                Icons.cancel_rounded,
                AppColors.grey500,
                AppColors.grey50,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
    Color bgColor,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: 22.sp, color: color),
            SizedBox(height: 6.h),
            Text(
              value,
              style: AppTextStyle.titleLarge.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: AppTextStyle.caption.copyWith(
                fontSize: 11.sp,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminsList() {
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
      itemCount: _filteredAdmins.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) =>
          _buildAdminCard(_filteredAdmins[index], index),
    );
  }

  Widget _buildAdminCard(Map<String, dynamic> admin, int index) {
    final bool isActive = admin['status'] == 'active';
    final Color adminColor = admin['color'];
    final List<String> permissions = List<String>.from(admin['permissions']);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey100, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header section
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                // Avatar
                Container(
                  width: 56.w,
                  height: 56.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [adminColor, adminColor.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(14.r),
                    boxShadow: [
                      BoxShadow(
                        color: adminColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      admin['avatar'],
                      style: AppTextStyle.titleMedium.copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 14.w),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              admin['name'],
                              style: AppTextStyle.titleMedium.copyWith(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppColors.successSoft
                                  : AppColors.grey50,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6.w,
                                  height: 6.h,
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? AppColors.success
                                        : AppColors.grey400,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: 5.w),
                                Text(
                                  isActive ? 'Active' : 'Inactive',
                                  style: AppTextStyle.caption.copyWith(
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w700,
                                    color: isActive
                                        ? AppColors.success
                                        : AppColors.grey600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        children: [
                          Icon(
                            Icons.business_center_rounded,
                            size: 12.sp,
                            color: AppColors.grey500,
                          ),
                          SizedBox(width: 5.w),
                          Expanded(
                            child: Text(
                              admin['role'],
                              style: AppTextStyle.bodySmall.copyWith(
                                fontSize: 12.sp,
                                color: AppColors.grey600,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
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
                                fontSize: 11.sp,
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
                SizedBox(width: 10.w),

                // More menu
                _buildPopupMenu(admin, index),
              ],
            ),
          ),

          // Permissions section
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.r),
                bottomRight: Radius.circular(16.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 14.sp,
                      color: AppColors.grey600,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      'Permissions',
                      style: AppTextStyle.labelSmall.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey600,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Joined ${admin['joinedDate']}',
                      style: AppTextStyle.caption.copyWith(
                        fontSize: 10.sp,
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Wrap(
                  spacing: 6.w,
                  runSpacing: 6.h,
                  children: permissions.map((permission) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(6.r),
                        border: Border.all(color: AppColors.grey200, width: 1),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 12.sp,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 5.w),
                          Text(
                            permission,
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopupMenu(Map<String, dynamic> admin, int index) {
    final bool isActive = admin['status'] == 'active';

    return PopupMenuButton<String>(
      padding: EdgeInsets.zero,
      icon: Container(
        width: 32.w,
        height: 32.h,
        decoration: BoxDecoration(
          color: AppColors.grey50,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.grey200, width: 1),
        ),
        child: Icon(
          Icons.more_vert_rounded,
          size: 18.sp,
          color: AppColors.grey600,
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 4,
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      offset: Offset(-10.w, 40.h),
      onSelected: (String result) {
        if (result == 'edit') {
          Get.toNamed(AppRoutes.EDIT_SUB_ADMIN, arguments: index);
        } else if (result == 'deactivate') {
          _showDeactivateDialog(admin, index);
        } else if (result == 'activate') {
          _showActivateDialog(admin, index);
        } else if (result == 'delete') {
          _showDeleteDialog(admin, index);
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'edit',
          height: 48.h,
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 18.sp, color: AppColors.primary),
              SizedBox(width: 12.w),
              Text(
                'Edit Permissions',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        if (isActive)
          PopupMenuItem<String>(
            value: 'deactivate',
            height: 48.h,
            child: Row(
              children: [
                Icon(
                  Icons.block_rounded,
                  size: 18.sp,
                  color: AppColors.warning,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Deactivate',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          )
        else
          PopupMenuItem<String>(
            value: 'activate',
            height: 48.h,
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 18.sp,
                  color: AppColors.success,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Activate',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        PopupMenuItem<String>(
          value: 'delete',
          height: 48.h,
          child: Row(
            children: [
              Icon(
                Icons.delete_outline_rounded,
                size: 18.sp,
                color: AppColors.error,
              ),
              SizedBox(width: 12.w),
              Text(
                'Delete',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: AppColors.grey50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.people_outline_rounded,
                size: 60.sp,
                color: AppColors.grey400,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              _searchQuery.isEmpty ? 'No Sub Admins Yet' : 'No Results Found',
              style: AppTextStyle.titleLarge.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              _searchQuery.isEmpty
                  ? 'Add your first sub admin to manage\nyour system more efficiently'
                  : 'Try adjusting your search terms',
              style: AppTextStyle.bodyMedium.copyWith(
                fontSize: 14.sp,
                color: AppColors.grey500,
              ),
              textAlign: TextAlign.center,
            ),
            if (_searchQuery.isEmpty) ...[
              SizedBox(height: 28.h),
              CustomButton.filled(
                text: 'Add Sub Admin',
                icon: Icons.add_rounded,
                size: ButtonSize.medium,
                fullWidth: false,
                onPressed: () => Get.toNamed(AppRoutes.CREATE_SUB_ADMIN),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showActivateDialog(Map<String, dynamic> admin, int index) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.w,
                height: 64.h,
                decoration: BoxDecoration(
                  color: AppColors.successSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  size: 32.sp,
                  color: AppColors.success,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Activate Sub Admin?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'This will restore ${admin['name']}\'s access to the system.',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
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
                    child: CustomButton.success(
                      text: 'Activate',
                      size: ButtonSize.medium,
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Activated',
                          '${admin['name']} has been activated',
                          backgroundColor: AppColors.success,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 12.r,
                          duration: Duration(seconds: 2),
                          icon: Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.white,
                          ),
                        );
                        setState(() {
                          admin['status'] = 'active';
                        });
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

  void _showDeactivateDialog(Map<String, dynamic> admin, int index) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.w,
                height: 64.h,
                decoration: BoxDecoration(
                  color: AppColors.warningSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.block_rounded,
                  size: 32.sp,
                  color: AppColors.warning,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Deactivate Sub Admin?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'This will temporarily suspend ${admin['name']}\'s access. You can reactivate later.',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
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
                    child: CustomButton(
                      text: 'Deactivate',
                      variant: ButtonVariant.filled,
                      color: AppColors.warning,
                      size: ButtonSize.medium,
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Deactivated',
                          '${admin['name']} has been deactivated',
                          backgroundColor: AppColors.warning,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 12.r,
                          duration: Duration(seconds: 2),
                          icon: Icon(
                            Icons.block_rounded,
                            color: AppColors.white,
                          ),
                        );
                        setState(() {
                          admin['status'] = 'inactive';
                        });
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

  void _showDeleteDialog(Map<String, dynamic> admin, int index) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64.w,
                height: 64.h,
                decoration: BoxDecoration(
                  color: AppColors.errorSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 32.sp,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                'Delete Sub Admin?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                'Are you sure you want to permanently delete ${admin['name']}? This action cannot be undone.',
                style: AppTextStyle.bodyMedium.copyWith(
                  fontSize: 14.sp,
                  color: AppColors.grey600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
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
                        'All data and permissions will be lost',
                        style: AppTextStyle.bodySmall.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.error,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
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
                      text: 'Delete',
                      size: ButtonSize.medium,
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Deleted',
                          '${admin['name']} has been removed',
                          backgroundColor: AppColors.error,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 12.r,
                          duration: Duration(seconds: 2),
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.white,
                          ),
                        );
                        setState(() {
                          _subAdmins.removeAt(index);
                        });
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
}
