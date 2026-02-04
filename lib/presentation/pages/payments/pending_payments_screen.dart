import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class PendingPaymentsScreen extends StatelessWidget {
  const PendingPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Pending Payments', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Stats cards
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Total Due',
                    value: '\$2,450',
                    color: AppColors.error,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _StatCard(
                    title: 'Overdue',
                    value: '\$560',
                    color: AppColors.warning,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            
            // Filters
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: 'All Dates',
                      items: <String>['All Dates', 'Today', 'Yesterday', 'This Week', 'This Month']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: AppTextStyle.bodySmall),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        // Handle date filter
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Filter by date',
                        hintStyle: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: 'All Methods',
                      items: <String>['All Methods', 'Cash', 'Online']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, style: AppTextStyle.bodySmall),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        // Handle payment method filter
                      },
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Payment method',
                        hintStyle: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Search payments...',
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
            
            // Pending payments list
            Expanded(
              child: ListView.separated(
                itemCount: 6,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: AppColors.errorContainer,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Icon(
                          Icons.payment,
                          color: AppColors.error,
                        ),
                      ),
                      title: Text('Payment #${index + 2001}', style: AppTextStyle.titleSmall),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Customer: John Doe', style: AppTextStyle.bodySmall),
                          Text('Due: ${DateTime.now().add(Duration(days: index)).day}/${DateTime.now().add(Duration(days: index)).month}',
                            style: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${(index + 1) * 85}.00',
                            style: AppTextStyle.titleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: AppColors.errorContainer,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              'Pending',
                              style: AppTextStyle.caption.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        Get.snackbar('Payment Details', 'View payment details for #${index + 2001}');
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
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Container(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyle.bodySmall.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              value,
              style: AppTextStyle.headlineSmall.copyWith(
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}