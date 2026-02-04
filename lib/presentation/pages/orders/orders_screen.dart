import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Orders', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Status filter tabs
            Container(
              height: 40.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _StatusTab(title: 'All', isSelected: true, color: AppColors.primary),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Pending', isSelected: false, color: AppColors.pending),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Confirmed', isSelected: false, color: AppColors.success),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Preparing', isSelected: false, color: AppColors.preparing),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Out for Delivery', isSelected: false, color: AppColors.outForDelivery),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Delivered', isSelected: false, color: AppColors.delivered),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Cancelled', isSelected: false, color: AppColors.cancelled),
                  SizedBox(width: 10.w),
                  _StatusTab(title: 'Returned', isSelected: false, color: AppColors.returned),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search orders...',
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
            
            // Orders list
            Expanded(
              child: ListView.separated(
                itemCount: 8,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  Color statusColor = _getStatusColor(index % 5);
                  IconData statusIcon = _getStatusIcon(index % 5);

                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: statusColor,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          statusIcon,
                          color: AppColors.onPrimary,
                        ),
                      ),
                      title: Text('Order #${index + 1001}', style: AppTextStyle.titleSmall),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Customer: John Doe', style: AppTextStyle.bodySmall),
                          Text('Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                            style: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                      trailing: Text(
                        '\$${(index + 1) * 45}.00',
                        style: AppTextStyle.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        Get.toNamed(AppRoutes.ORDER_DETAILS, arguments: index);
                      },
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

  Color _getStatusColor(int statusIndex) {
    switch (statusIndex) {
      case 0: return Colors.orange; // Pending
      case 1: return Colors.blue; // Confirmed
      case 2: return Colors.purple; // Preparing
      case 3: return Colors.teal; // Out for delivery
      case 4: return Colors.green; // Delivered
      default: return Colors.grey;
    }
  }

  IconData _getStatusIcon(int statusIndex) {
    switch (statusIndex) {
      case 0: return Icons.hourglass_empty; // Pending
      case 1: return Icons.check_circle; // Confirmed
      case 2: return Icons.local_dining; // Preparing
      case 3: return Icons.delivery_dining; // Out for delivery
      case 4: return Icons.done_all; // Delivered
      default: return Icons.help;
    }
  }
}

class _StatusTab extends StatelessWidget {
  final String title;
  final bool isSelected;
  final Color color;

  const _StatusTab({
    required this.title,
    required this.isSelected,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: isSelected ? color : Colors.transparent,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isSelected ? color : AppColors.onSurfaceVariant,
        ),
      ),
      child: Center(
        child: Text(
          title,
          style: AppTextStyle.bodySmall.copyWith(
            color: isSelected ? AppColors.onPrimary : AppColors.onSurface,
          ),
        ),
      ),
    );
  }
}