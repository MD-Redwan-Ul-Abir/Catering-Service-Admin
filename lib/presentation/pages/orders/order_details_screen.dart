import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderId = Get.arguments ?? 0;

    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded,
              color: AppColors.textPrimary, size: 20.sp),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Order #${orderId + 1001}',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 20.sp,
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
              icon: Icon(Icons.more_vert_rounded,
                  color: AppColors.grey700, size: 22.sp),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.h),
            _buildStatusHeader(),
            SizedBox(height: 20.h),
            _buildStatusTimeline(),
            SizedBox(height: 20.h),
            _buildCustomerCard(),
            SizedBox(height: 16.h),
            _buildOrderItemsCard(),
            SizedBox(height: 16.h),
            _buildSummaryCard(),
            SizedBox(height: 16.h),
            _buildDeliveryCard(),
            SizedBox(height: 24.h),
            _buildActionButtons(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  // ─── Status Header ───

  Widget _buildStatusHeader() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.pending.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.pending.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: AppColors.pending.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.schedule_rounded,
                size: 24.sp, color: AppColors.pending),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pending',
                  style: AppTextStyle.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.pending,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Waiting for confirmation',
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey600,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: AppColors.warningSoft,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              'COD',
              style: AppTextStyle.labelSmall.copyWith(
                color: AppColors.warning,
                fontWeight: FontWeight.w700,
                fontSize: 11.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Status Timeline ───

  Widget _buildStatusTimeline() {
    final steps = [
      _TimelineStep('Order Placed', '2:30 PM', true),
      _TimelineStep('Confirmed', '', false),
      _TimelineStep('Preparing', '', false),
      _TimelineStep('Out for Delivery', '', false),
      _TimelineStep('Delivered', '', false),
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Progress',
            style: AppTextStyle.titleSmall.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            children: steps.asMap().entries.map((entry) {
              final i = entry.key;
              final step = entry.value;
              final isLast = i == steps.length - 1;

              return Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 24.w,
                            height: 24.h,
                            decoration: BoxDecoration(
                              color: step.completed
                                  ? AppColors.primary
                                  : AppColors.grey200,
                              shape: BoxShape.circle,
                            ),
                            child: step.completed
                                ? Icon(Icons.check_rounded,
                                    size: 14.sp, color: AppColors.white)
                                : null,
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            step.label,
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 8.sp,
                              fontWeight: step.completed
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: step.completed
                                  ? AppColors.textPrimary
                                  : AppColors.grey400,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          height: 2.h,
                          margin: EdgeInsets.only(bottom: 20.h),
                          color: step.completed
                              ? AppColors.primary
                              : AppColors.grey200,
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ─── Customer Card ───

  Widget _buildCustomerCard() {
    return _buildSection(
      title: 'Customer',
      icon: Icons.person_outline_rounded,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Text(
                    'J',
                    style: AppTextStyle.titleMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 18.sp,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'John Doe',
                      style: AppTextStyle.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'john.doe@example.com',
                      style: AppTextStyle.caption.copyWith(
                        color: AppColors.grey500,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: IconButton(
                  icon: Icon(Icons.chat_bubble_outline_rounded,
                      color: AppColors.primary, size: 18.sp),
                  onPressed: () {
                    Get.snackbar('Chat', 'Opening chat with customer',
                        snackPosition: SnackPosition.BOTTOM);
                  },
                  constraints: BoxConstraints(
                    minWidth: 36.w,
                    minHeight: 36.h,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Divider(height: 1, color: AppColors.grey100),
          SizedBox(height: 14.h),
          _buildInfoItem(Icons.phone_outlined, '+1 234 567 8900'),
          SizedBox(height: 10.h),
          _buildInfoItem(Icons.location_on_outlined, '123 Main St, City, Country'),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: AppColors.grey400),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey600,
              fontSize: 13.sp,
            ),
          ),
        ),
      ],
    );
  }

  // ─── Order Items Card ───

  Widget _buildOrderItemsCard() {
    final items = [
      {'name': 'Grilled Chicken Salad', 'qty': 2, 'price': 15.99},
      {'name': 'Beef Burger', 'qty': 1, 'price': 12.50},
      {'name': 'Caesar Salad', 'qty': 1, 'price': 10.99},
    ];

    return _buildSection(
      title: 'Order Items',
      icon: Icons.receipt_long_outlined,
      child: Column(
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final qty = item['qty'] as int;
          final price = item['price'] as double;

          return Column(
            children: [
              if (i > 0)
                Divider(height: 1, color: AppColors.grey100),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Row(
                  children: [
                    Container(
                      width: 28.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Center(
                        child: Text(
                          '${qty}x',
                          style: AppTextStyle.labelSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 10.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] as String,
                            style: AppTextStyle.titleSmall.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.sp,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            '\$${price.toStringAsFixed(2)} each',
                            style: AppTextStyle.caption.copyWith(
                              color: AppColors.grey500,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '\$${(price * qty).toStringAsFixed(2)}',
                      style: AppTextStyle.titleSmall.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.sp,
                      ),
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

  // ─── Summary Card ───

  Widget _buildSummaryCard() {
    return _buildSection(
      title: 'Payment Summary',
      icon: Icons.payment_outlined,
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', '\$68.47', false),
          SizedBox(height: 8.h),
          _buildSummaryRow('Delivery Fee', '\$3.00', false),
          SizedBox(height: 8.h),
          _buildSummaryRow('Tax', '\$5.48', false),
          SizedBox(height: 12.h),
          Divider(height: 1, color: AppColors.grey200),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              Text(
                '\$76.95',
                style: AppTextStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 17.sp,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, bool isBold) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyle.bodySmall.copyWith(
            color: AppColors.grey600,
            fontSize: 13.sp,
          ),
        ),
        Text(
          value,
          style: AppTextStyle.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 13.sp,
          ),
        ),
      ],
    );
  }

  // ─── Delivery Card ───

  Widget _buildDeliveryCard() {
    return _buildSection(
      title: 'Delivery Details',
      icon: Icons.local_shipping_outlined,
      child: Column(
        children: [
          _buildDeliveryRow(
              Icons.calendar_today_outlined, 'Date', 'Today, Feb 09'),
          SizedBox(height: 12.h),
          _buildDeliveryRow(
              Icons.access_time_rounded, 'Time', 'As soon as possible'),
          SizedBox(height: 12.h),
          _buildDeliveryRow(
              Icons.note_outlined, 'Instructions', 'Ring doorbell twice'),
        ],
      ),
    );
  }

  Widget _buildDeliveryRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, size: 16.sp, color: AppColors.grey600),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTextStyle.caption.copyWith(
                color: AppColors.grey400,
                fontSize: 10.sp,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              value,
              style: AppTextStyle.titleSmall.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Action Buttons ───

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              label: 'Update Status',
              icon: Icons.sync_rounded,
              color: AppColors.pending,
              isFilled: false,
              onTap: () => _showStatusChangeDialog(),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildActionButton(
              label: 'Delivery Proof',
              icon: Icons.camera_alt_outlined,
              color: AppColors.primary,
              isFilled: true,
              onTap: () {
                Get.snackbar('Upload', 'Upload delivery proof',
                    snackPosition: SnackPosition.BOTTOM);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    required bool isFilled,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            color: isFilled ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: color, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 18.sp,
                  color: isFilled ? AppColors.white : color),
              SizedBox(width: 8.w),
              Text(
                label,
                style: AppTextStyle.labelLarge.copyWith(
                  color: isFilled ? AppColors.white : color,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Section Builder ───

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18.sp, color: AppColors.grey600),
              SizedBox(width: 8.w),
              Text(
                title,
                style: AppTextStyle.titleSmall.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          child,
        ],
      ),
    );
  }

  // ─── Status Change Bottom Sheet ───

  void _showStatusChangeDialog() {
    final options = [
      _StatusChoice('Confirmed', Icons.check_circle_outline_rounded, AppColors.confirmed),
      _StatusChoice('Preparing', Icons.restaurant_rounded, AppColors.preparing),
      _StatusChoice('Out for Delivery', Icons.delivery_dining_rounded, AppColors.outForDelivery),
      _StatusChoice('Delivered', Icons.task_alt_rounded, AppColors.delivered),
      _StatusChoice('Cancelled', Icons.cancel_outlined, AppColors.cancelled),
      _StatusChoice('Returned', Icons.assignment_return_outlined, AppColors.returned),
    ];

    Get.bottomSheet(
      Container(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 30.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.grey300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'Update Order Status',
              style: AppTextStyle.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18.sp,
              ),
            ),
            SizedBox(height: 20.h),
            ...options.map((opt) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Get.back();
                    Get.snackbar(
                      'Status Updated',
                      'Order marked as ${opt.label}',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: opt.color,
                      colorText: AppColors.white,
                    );
                  },
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 16.w, vertical: 14.h),
                    decoration: BoxDecoration(
                      color: opt.color.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: opt.color.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36.w,
                          height: 36.h,
                          decoration: BoxDecoration(
                            color: opt.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(opt.icon,
                              size: 18.sp, color: opt.color),
                        ),
                        SizedBox(width: 14.w),
                        Text(
                          opt.label,
                          style: AppTextStyle.titleSmall.copyWith(
                            color: opt.color,
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                          ),
                        ),
                        const Spacer(),
                        Icon(Icons.arrow_forward_ios_rounded,
                            size: 14.sp, color: opt.color),
                      ],
                    ),
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _TimelineStep {
  final String label;
  final String time;
  final bool completed;
  const _TimelineStep(this.label, this.time, this.completed);
}

class _StatusChoice {
  final String label;
  final IconData icon;
  final Color color;
  const _StatusChoice(this.label, this.icon, this.color);
}
