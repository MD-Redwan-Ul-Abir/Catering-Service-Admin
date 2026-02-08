import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.textPrimary,
            size: 20.sp,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Notifications',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.snackbar(
                'Marked All Read',
                'All notifications marked as read',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text(
              'Mark all read',
              style: AppTextStyle.bodySmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter tabs
          Container(
            color: AppColors.white,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Row(
              children: [
                _buildFilterChip('All', true),
                SizedBox(width: 8.w),
                _buildFilterChip('Unread', false),
                SizedBox(width: 8.w),
                _buildFilterChip('Orders', false),
                SizedBox(width: 8.w),
                _buildFilterChip('Payments', false),
              ],
            ),
          ),
          Divider(height: 1, color: AppColors.grey200),

          // Notifications list
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              children: [
                _buildDateHeader('Today'),
                _buildNotificationTile(
                  type: 'new_order',
                  title: 'New Order Received',
                  message: 'Order #1024 from Sarah Johnson - 3 items worth \$75.00',
                  time: '2 min ago',
                  isRead: false,
                ),
                _buildNotificationTile(
                  type: 'payment_success',
                  title: 'Payment Received',
                  message: 'Payment of \$125.00 received for Order #1022 from Emily Davis',
                  time: '15 min ago',
                  isRead: false,
                ),
                _buildNotificationTile(
                  type: 'order_status',
                  title: 'Order Delivered',
                  message: 'Order #1019 has been successfully delivered to Mike Chen',
                  time: '1 hour ago',
                  isRead: true,
                ),
                _buildNotificationTile(
                  type: 'food_returned',
                  title: 'Food Returned',
                  message: 'Order #1017 returned by Alex Rivera. Reason: Wrong items delivered',
                  time: '3 hours ago',
                  isRead: true,
                ),
                _buildDateHeader('Yesterday'),
                _buildNotificationTile(
                  type: 'delivery_reminder',
                  title: 'Delivery Reminder',
                  message: 'Order #1015 is scheduled for delivery in 30 minutes to Lisa Thompson',
                  time: '10:30 AM',
                  isRead: true,
                ),
                _buildNotificationTile(
                  type: 'new_order',
                  title: 'New Order Received',
                  message: 'Order #1014 from David Wilson - 2 items worth \$50.00',
                  time: '9:15 AM',
                  isRead: true,
                ),
                _buildNotificationTile(
                  type: 'payment_success',
                  title: 'Payment Received',
                  message: 'Payment of \$85.00 received for Order #1013 from Anna Brown',
                  time: '8:00 AM',
                  isRead: true,
                ),
                _buildDateHeader('Feb 3, 2026'),
                _buildNotificationTile(
                  type: 'order_status',
                  title: 'Order Cancelled',
                  message: 'Order #1010 has been cancelled by James Lee. Reason: Change of plans',
                  time: '4:30 PM',
                  isRead: true,
                ),
                _buildNotificationTile(
                  type: 'new_order',
                  title: 'New Order Received',
                  message: 'Order #1009 from Rachel Green - 5 items worth \$150.00',
                  time: '2:00 PM',
                  isRead: true,
                ),
                SizedBox(height: 80.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.grey300,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: AppTextStyle.labelSmall.copyWith(
          color: isSelected ? AppColors.white : AppColors.grey700,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          fontSize: 12.sp,
        ),
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
      child: Text(
        date,
        style: AppTextStyle.labelMedium.copyWith(
          color: AppColors.grey600,
          fontWeight: FontWeight.w600,
          fontSize: 12.sp,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildNotificationTile({
    required String type,
    required String title,
    required String message,
    required String time,
    required bool isRead,
  }) {
    final config = _getNotificationConfig(type);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: isRead ? AppColors.white : config.color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isRead ? AppColors.grey200 : config.color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Get.snackbar(
              title,
              'Notification details',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.all(14.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    color: config.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(
                    config.icon,
                    size: 20.sp,
                    color: config.color,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: AppTextStyle.titleSmall.copyWith(
                                fontWeight: isRead
                                    ? FontWeight.w500
                                    : FontWeight.w700,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                          if (!isRead)
                            Container(
                              width: 8.w,
                              height: 8.h,
                              decoration: BoxDecoration(
                                color: config.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        message,
                        style: AppTextStyle.bodySmall.copyWith(
                          color: AppColors.grey600,
                          fontSize: 12.sp,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        time,
                        style: AppTextStyle.caption.copyWith(
                          color: AppColors.grey400,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _NotificationConfig _getNotificationConfig(String type) {
    switch (type) {
      case 'new_order':
        return _NotificationConfig(
          icon: Icons.shopping_bag_outlined,
          color: AppColors.primary,
        );
      case 'payment_success':
        return _NotificationConfig(
          icon: Icons.payment_rounded,
          color: AppColors.success,
        );
      case 'order_status':
        return _NotificationConfig(
          icon: Icons.local_shipping_outlined,
          color: AppColors.info,
        );
      case 'delivery_reminder':
        return _NotificationConfig(
          icon: Icons.alarm_rounded,
          color: AppColors.warning,
        );
      case 'food_returned':
        return _NotificationConfig(
          icon: Icons.assignment_return_outlined,
          color: AppColors.error,
        );
      default:
        return _NotificationConfig(
          icon: Icons.notifications_outlined,
          color: AppColors.grey,
        );
    }
  }
}

class _NotificationConfig {
  final IconData icon;
  final Color color;

  const _NotificationConfig({required this.icon, required this.color});
}
