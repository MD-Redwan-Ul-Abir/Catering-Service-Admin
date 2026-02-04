import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_style.dart';

class OrderCard extends StatelessWidget {
  final String orderId;
  final String customerName;
  final String orderDate;
  final String totalAmount;
  final String status;
  final Color statusColor;
  final IconData statusIcon;
  final VoidCallback? onTap;
  final String? customerPhone;
  final String? menuName;
  final int? quantity;

  const OrderCard({
    Key? key,
    required this.orderId,
    required this.customerName,
    required this.orderDate,
    required this.totalAmount,
    required this.status,
    required this.statusColor,
    required this.statusIcon,
    this.onTap,
    this.customerPhone,
    this.menuName,
    this.quantity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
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
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Order ID and Status
                _buildHeader(),

                SizedBox(height: 12.h),

                // Divider
                Divider(color: AppColors.grey200, height: 1, thickness: 1),

                SizedBox(height: 12.h),

                // Customer info and menu
                _buildCustomerInfo(),

                if (menuName != null) ...[
                  SizedBox(height: 8.h),
                  _buildMenuInfo(),
                ],

                SizedBox(height: 12.h),

                // Footer: Date, Amount, and Arrow
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Order ID with icon
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.receipt_long_rounded,
                size: 18.sp,
                color: statusColor,
              ),
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order ID',
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
                Text(
                  orderId,
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),

        // Status badge
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                statusColor.withOpacity(0.15),
                statusColor.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: statusColor.withOpacity(0.3), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6.w,
                height: 6.h,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: statusColor.withOpacity(0.5),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                status,
                style: AppTextStyle.labelSmall.copyWith(
                  color: statusColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerInfo() {
    return Row(
      children: [
        // Customer avatar
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.8),
                AppColors.primaryDark,
              ],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              customerName.isNotEmpty ? customerName[0].toUpperCase() : '?',
              style: AppTextStyle.titleMedium.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),

        SizedBox(width: 12.w),

        // Customer details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                customerName,
                style: AppTextStyle.titleSmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (customerPhone != null) ...[
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Icon(
                      Icons.phone_outlined,
                      size: 12.sp,
                      color: AppColors.grey500,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      customerPhone!,
                      style: AppTextStyle.caption.copyWith(
                        color: AppColors.grey600,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMenuInfo() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.grey50,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.restaurant_rounded, size: 16.sp, color: AppColors.grey600),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              menuName!,
              style: AppTextStyle.bodySmall.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (quantity != null) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                'x$quantity',
                style: AppTextStyle.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Date and time
        Row(
          children: [
            Icon(
              Icons.access_time_rounded,
              size: 14.sp,
              color: AppColors.grey500,
            ),
            SizedBox(width: 6.w),
            Text(
              orderDate,
              style: AppTextStyle.bodySmall.copyWith(color: AppColors.grey600),
            ),
          ],
        ),

        // Amount
        Row(
          children: [
            Text(
              'Total: ',
              style: AppTextStyle.bodySmall.copyWith(color: AppColors.grey600),
            ),
            Text(
              totalAmount,
              style: AppTextStyle.titleMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.all(6.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12.sp,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
