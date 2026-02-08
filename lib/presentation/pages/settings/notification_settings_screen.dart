import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _pushNotifications = true;
  bool _newOrders = true;
  bool _orderStatusUpdates = true;
  bool _paymentNotifications = true;
  bool _deliveryReminders = true;
  bool _foodReturns = true;
  bool _chatMessages = true;
  bool _subAdminActivity = false;
  bool _dailyReports = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;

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
          'Notification Settings',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),

            // Master toggle
            _buildMasterToggle(),
            SizedBox(height: 20.h),

            // Order notifications
            _buildSectionHeader('Order Notifications'),
            SizedBox(height: 8.h),
            _buildSettingsCard([
              _SettingItem(
                icon: Icons.shopping_bag_outlined,
                title: 'New Orders',
                subtitle: 'Get notified when a new order is placed',
                color: AppColors.primary,
                value: _newOrders,
                onChanged: (v) => setState(() => _newOrders = v),
              ),
              _SettingItem(
                icon: Icons.local_shipping_outlined,
                title: 'Order Status Updates',
                subtitle: 'Updates when order status changes',
                color: AppColors.info,
                value: _orderStatusUpdates,
                onChanged: (v) => setState(() => _orderStatusUpdates = v),
              ),
              _SettingItem(
                icon: Icons.alarm_rounded,
                title: 'Delivery Reminders',
                subtitle: 'Reminders 30 min before delivery',
                color: AppColors.warning,
                value: _deliveryReminders,
                onChanged: (v) => setState(() => _deliveryReminders = v),
              ),
              _SettingItem(
                icon: Icons.assignment_return_outlined,
                title: 'Food Returns',
                subtitle: 'Alerts when food is returned',
                color: AppColors.error,
                value: _foodReturns,
                onChanged: (v) => setState(() => _foodReturns = v),
              ),
            ]),
            SizedBox(height: 20.h),

            // Payment notifications
            _buildSectionHeader('Payment Notifications'),
            SizedBox(height: 8.h),
            _buildSettingsCard([
              _SettingItem(
                icon: Icons.payment_rounded,
                title: 'Payment Updates',
                subtitle: 'Successful payments and failures',
                color: AppColors.success,
                value: _paymentNotifications,
                onChanged: (v) => setState(() => _paymentNotifications = v),
              ),
            ]),
            SizedBox(height: 20.h),

            // Communication
            _buildSectionHeader('Communication'),
            SizedBox(height: 8.h),
            _buildSettingsCard([
              _SettingItem(
                icon: Icons.chat_bubble_outline_rounded,
                title: 'Chat Messages',
                subtitle: 'New messages from customers',
                color: AppColors.accent,
                value: _chatMessages,
                onChanged: (v) => setState(() => _chatMessages = v),
              ),
            ]),
            SizedBox(height: 20.h),

            // Admin & Reports
            _buildSectionHeader('Admin & Reports'),
            SizedBox(height: 8.h),
            _buildSettingsCard([
              _SettingItem(
                icon: Icons.people_outline_rounded,
                title: 'Sub Admin Activity',
                subtitle: 'Actions performed by sub admins',
                color: AppColors.preparing,
                value: _subAdminActivity,
                onChanged: (v) => setState(() => _subAdminActivity = v),
              ),
              _SettingItem(
                icon: Icons.summarize_outlined,
                title: 'Daily Reports',
                subtitle: 'Daily summary at end of day',
                color: AppColors.secondary,
                value: _dailyReports,
                onChanged: (v) => setState(() => _dailyReports = v),
              ),
            ]),
            SizedBox(height: 20.h),

            // Sound & Vibration
            _buildSectionHeader('Sound & Vibration'),
            SizedBox(height: 8.h),
            _buildSettingsCard([
              _SettingItem(
                icon: Icons.volume_up_rounded,
                title: 'Sound',
                subtitle: 'Play sound for notifications',
                color: AppColors.grey,
                value: _soundEnabled,
                onChanged: (v) => setState(() => _soundEnabled = v),
              ),
              _SettingItem(
                icon: Icons.vibration_rounded,
                title: 'Vibration',
                subtitle: 'Vibrate for notifications',
                color: AppColors.grey,
                value: _vibrationEnabled,
                onChanged: (v) => setState(() => _vibrationEnabled = v),
              ),
            ]),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildMasterToggle() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: _pushNotifications
            ? AppColors.primary.withOpacity(0.05)
            : AppColors.grey50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: _pushNotifications
              ? AppColors.primary.withOpacity(0.2)
              : AppColors.grey200,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44.w,
            height: 44.h,
            decoration: BoxDecoration(
              color: _pushNotifications
                  ? AppColors.primary.withOpacity(0.1)
                  : AppColors.grey100,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.notifications_active_rounded,
              size: 22.sp,
              color: _pushNotifications ? AppColors.primary : AppColors.grey500,
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Push Notifications',
                  style: AppTextStyle.titleSmall.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  _pushNotifications
                      ? 'All notifications are enabled'
                      : 'All notifications are disabled',
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey500,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: _pushNotifications,
            onChanged: (v) => setState(() => _pushNotifications = v),
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Text(
        title,
        style: AppTextStyle.labelMedium.copyWith(
          color: AppColors.grey600,
          fontWeight: FontWeight.w600,
          fontSize: 12.sp,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<_SettingItem> items) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              if (index > 0)
                Divider(height: 1, color: AppColors.grey100, indent: 56.w),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    Container(
                      width: 36.w,
                      height: 36.h,
                      decoration: BoxDecoration(
                        color: item.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        item.icon,
                        size: 18.sp,
                        color: item.color,
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: AppTextStyle.titleSmall.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            item.subtitle,
                            style: AppTextStyle.caption.copyWith(
                              color: AppColors.grey500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch.adaptive(
                      value: _pushNotifications && item.value,
                      onChanged: _pushNotifications ? item.onChanged : null,
                      activeColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _SettingItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.value,
    required this.onChanged,
  });
}
