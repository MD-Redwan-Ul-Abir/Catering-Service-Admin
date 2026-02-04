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
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Order Details', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order header
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Order #${orderId + 1001}',
                          style: AppTextStyle.headlineSmall,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                          decoration: BoxDecoration(
                            color: AppColors.pending,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            'Pending',
                            style: AppTextStyle.caption.copyWith(
                              color: AppColors.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Placed on: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                      style: AppTextStyle.bodyMedium.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              
              // Customer info
              Text(
                'Customer Information',
                style: AppTextStyle.titleMedium,
              ),
              SizedBox(height: 10.h),
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(label: 'Name:', value: 'John Doe', textStyle: AppTextStyle.bodyMedium),
                      _InfoRow(label: 'Email:', value: 'john.doe@example.com', textStyle: AppTextStyle.bodyMedium),
                      _InfoRow(label: 'Phone:', value: '+1 234 567 8900', textStyle: AppTextStyle.bodyMedium),
                      _InfoRow(label: 'Address:', value: '123 Main St, City, Country', textStyle: AppTextStyle.bodyMedium),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Order items
              Text(
                'Order Items',
                style: AppTextStyle.titleMedium,
              ),
              SizedBox(height: 10.h),
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      _OrderItem(name: 'Grilled Chicken Salad', price: 15.99, quantity: 2, textStyle: AppTextStyle.bodyMedium),
                      Divider(height: 20.h),
                      _OrderItem(name: 'Beef Burger', price: 12.50, quantity: 1, textStyle: AppTextStyle.bodyMedium),
                      Divider(height: 20.h),
                      _OrderItem(name: 'Caesar Salad', price: 10.99, quantity: 1, textStyle: AppTextStyle.bodyMedium),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Order summary
              Text(
                'Order Summary',
                style: AppTextStyle.titleMedium,
              ),
              SizedBox(height: 10.h),
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      _SummaryRow(label: 'Subtotal:', value: '\$68.47', textStyle: AppTextStyle.bodyMedium),
                      _SummaryRow(label: 'Delivery Fee:', value: '\$3.00', textStyle: AppTextStyle.bodyMedium),
                      _SummaryRow(label: 'Tax:', value: '\$5.48', textStyle: AppTextStyle.bodyMedium),
                      Divider(height: 20.h),
                      _SummaryRow(
                        label: 'Total:',
                        value: '\$76.95',
                        isBold: true,
                        textStyle: AppTextStyle.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Delivery info
              Text(
                'Delivery Information',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InfoRow(label: 'Delivery Date:', value: 'Today, ${DateTime.now().hour}:${DateTime.now().minute}', textStyle: AppTextStyle.bodyMedium),
                      _InfoRow(label: 'Delivery Time:', value: 'As soon as possible', textStyle: AppTextStyle.bodyMedium),
                      _InfoRow(label: 'Special Instructions:', value: 'Ring doorbell twice', textStyle: AppTextStyle.bodyMedium),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              
              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _showStatusChangeDialog(orderId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.pending,
                        foregroundColor: AppColors.onPrimary,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Update Status',
                        style: AppTextStyle.button,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.snackbar('Delivery Proof', 'Upload delivery proof');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.onPrimary,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Delivery Proof',
                        style: AppTextStyle.button,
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

  void _showStatusChangeDialog(int orderId) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Change Order Status',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            _StatusOption(
              title: 'Confirmed',
              color: Colors.blue,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order confirmed');
              },
            ),
            _StatusOption(
              title: 'Preparing',
              color: Colors.purple,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order is being prepared');
              },
            ),
            _StatusOption(
              title: 'Out for Delivery',
              color: Colors.teal,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order is out for delivery');
              },
            ),
            _StatusOption(
              title: 'Delivered',
              color: Colors.green,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order delivered');
              },
            ),
            _StatusOption(
              title: 'Cancelled',
              color: Colors.red,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order cancelled');
              },
            ),
            _StatusOption(
              title: 'Returned',
              color: Colors.orange,
              onTap: () {
                Get.back();
                Get.snackbar('Status Updated', 'Order returned');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle textStyle;

  const _InfoRow({required this.label, required this.value, required this.textStyle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: Text(
              label,
              style: textStyle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: textStyle,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderItem extends StatelessWidget {
  final String name;
  final double price;
  final int quantity;
  final TextStyle textStyle;

  const _OrderItem({
    required this.name,
    required this.price,
    required this.quantity,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            '$quantity x $name',
            style: textStyle,
          ),
        ),
        Expanded(
          child: Text(
            '\$${(price * quantity).toStringAsFixed(2)}',
            textAlign: TextAlign.right,
            style: textStyle,
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final TextStyle textStyle;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold ? textStyle.copyWith(fontWeight: FontWeight.bold) : textStyle,
          ),
          Text(
            value,
            style: isBold ? textStyle.copyWith(fontWeight: FontWeight.bold) : textStyle,
          ),
        ],
      ),
    );
  }
}

class _StatusOption extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _StatusOption({
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        margin: EdgeInsets.only(bottom: 10.h),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: color),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 12.sp,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 10.w),
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}