import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text('Dashboard', style: AppTextStyle.appBarTitle.copyWith(fontSize: 18.sp)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications, color: AppColors.onPrimary),
            onPressed: () {
              // Navigate to notifications
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, Admin!',
                style: AppTextStyle.headlineSmall,
              ),
              SizedBox(height: 10.h),
              Text(
                'Here\'s what\'s happening today',
                style: AppTextStyle.bodyMedium.copyWith(color: AppColors.onSurfaceVariant),
              ),
              SizedBox(height: 30.h),

              // Stats Cards
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'Total Served',
                      value: '124',
                      icon: Icons.restaurant,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: _StatCard(
                      title: 'Total Income',
                      value: '\$2,450',
                      icon: Icons.attach_money,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'Net Income',
                      value: '\$1,890',
                      icon: Icons.trending_up,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: _StatCard(
                      title: 'Pending',
                      value: '\$560',
                      icon: Icons.pending_actions,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30.h),
              Text(
                'Recent Orders',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15.h),

              // Recent Orders List
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primaryContainer,
                        child: Icon(Icons.food_bank, color: AppColors.primary),
                      ),
                      title: Text('Order #${index + 1001}', style: AppTextStyle.titleSmall),
                      subtitle: Text('Customer Name', style: AppTextStyle.bodySmall),
                      trailing: Text('\$${(index + 1) * 25}', style: AppTextStyle.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              ),

              SizedBox(height: 20.h),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.ORDERS);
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
                  'View All Orders',
                  style: AppTextStyle.button,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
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
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Icon(icon, color: color),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyle.bodySmall.copyWith(color: AppColors.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Text(
              value,
              style: AppTextStyle.headlineSmall.copyWith(fontSize: 20.sp, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
