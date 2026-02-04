import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';

class MenuCard extends StatelessWidget {
  final String name;
  final String description;
  final String price;
  final String category;
  final String imageUrl;
  final bool isAvailable;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool showActions;

  const MenuCard({
    Key? key,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    this.isAvailable = true,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.showActions = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isAvailable ? AppColors.grey200 : AppColors.grey300,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAvailable ? onTap : null,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image with category badge
                _buildImageSection(),

                SizedBox(width: 12.w),

                // Content
                Expanded(child: _buildContentSection()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Stack(
      children: [
        // Main image
        Container(
          width: 100.w,
          height: 100.h,
          decoration: BoxDecoration(
            color: AppColors.grey100,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowLight,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: imageUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.grey100,
                      child: Icon(
                        Icons.restaurant_rounded,
                        size: 40.sp,
                        color: AppColors.grey400,
                      ),
                    ),
                  )
                : Container(
                    color: AppColors.grey100,
                    child: Icon(
                      Icons.restaurant_rounded,
                      size: 40.sp,
                      color: AppColors.grey400,
                    ),
                  ),
          ),
        ),

        // Category badge
        Positioned(
          top: 6.h,
          right: 6.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.getCategoryColor(category).withOpacity(0.9),
              borderRadius: BorderRadius.circular(8.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              category.toUpperCase(),
              style: AppTextStyle.caption.copyWith(
                color: AppColors.white,
                fontSize: 9.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),

        // Unavailable overlay
        if (!isAvailable)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    'UNAVAILABLE',
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.white,
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildContentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title and availability
        Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: AppTextStyle.titleMedium.copyWith(
                  color: isAvailable
                      ? AppColors.textPrimary
                      : AppColors.grey500,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (showActions && (onEdit != null || onDelete != null))
              _buildActionMenu(),
          ],
        ),

        SizedBox(height: 4.h),

        // Description
        Text(
          description,
          style: AppTextStyle.bodySmall.copyWith(
            color: AppColors.grey600,
            height: 1.4,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        SizedBox(height: 8.h),

        // Price and status
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Price with gradient background
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.1),
                    AppColors.primary.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                price,
                style: AppTextStyle.titleSmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            // Availability indicator
            Container(
              width: 8.w,
              height: 8.h,
              decoration: BoxDecoration(
                color: isAvailable ? AppColors.success : AppColors.error,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: (isAvailable ? AppColors.success : AppColors.error)
                        .withOpacity(0.4),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionMenu() {
    return PopupMenuButton<String>(
      onSelected: (String result) {
        if (result == 'edit' && onEdit != null) {
          onEdit!();
        } else if (result == 'delete' && onDelete != null) {
          onDelete!();
        }
      },
      icon: Icon(
        Icons.more_vert_rounded,
        color: AppColors.grey600,
        size: 20.sp,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
        if (onEdit != null)
          PopupMenuItem<String>(
            value: 'edit',
            child: Row(
              children: [
                Icon(
                  Icons.edit_outlined,
                  size: 18.sp,
                  color: AppColors.primary,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Edit',
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        if (onDelete != null)
          PopupMenuItem<String>(
            value: 'delete',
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
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
