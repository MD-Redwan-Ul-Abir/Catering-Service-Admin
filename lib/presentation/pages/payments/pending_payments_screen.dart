import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/custom_button.dart';

class PendingPaymentsScreen extends StatelessWidget {
  const PendingPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Pending Payments',
        style: AppBarStyle.primary,
        showBackButton: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats section
            _buildStatsSection(),
            
            SizedBox(height: 20.h),

            // Filters and search row
            _buildFiltersRow(context),
            
            SizedBox(height: 16.h),

            // Section title
            Text(
              'Pending Payments',
              style: AppTextStyle.headlineMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 12.h),

            // Pending payments list
            Expanded(
              child: _buildPaymentsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.08),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 1,
                child: StatCard(
                  title: 'Total Due',
                  value: '\$2,450',
                  icon: Icons.attach_money_rounded,
                  color: AppColors.error,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 1,
                child: StatCard(
                  title: 'Overdue',
                  value: '\$560',
                  icon: Icons.warning_amber_rounded,
                  color: AppColors.warning,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: StatCard(
                  title: 'Pending',
                  value: '12',
                  icon: Icons.pending_actions_rounded,
                  color: AppColors.paymentPending,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                flex: 1,
                child: StatCard(
                  title: 'Avg. Amount',
                  value: '\$204',
                  icon: Icons.account_balance_wallet_rounded,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 1),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withOpacity(0.05),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'All Dates',
                isExpanded: true,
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
                style: AppTextStyle.bodySmall,
                icon: Icon(Icons.arrow_drop_down_rounded, color: AppColors.grey600),
                iconSize: 24.sp,
              ),
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border, width: 1),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow.withOpacity(0.05),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'All Methods',
                isExpanded: true,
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
                style: AppTextStyle.bodySmall,
                icon: Icon(Icons.arrow_drop_down_rounded, color: AppColors.grey600),
                iconSize: 24.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentsList() {
    return ListView.separated(
      itemCount: 6,
      separatorBuilder: (context, index) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return _buildPaymentItem(index);
      },
    );
  }

  Widget _buildPaymentItem(int index) {
    final paymentId = 'PAY-${2001 + index}';
    final customerName = 'John Doe';
    final dueDate = DateTime.now().add(Duration(days: index)).day.toString() + '/' + 
                   DateTime.now().add(Duration(days: index)).month.toString();
    final amount = '\$${(index + 1) * 85}.00';
    
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Payment header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                paymentId,
                style: AppTextStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                amount,
                style: AppTextStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          
          SizedBox(height: 12.h),
          
          // Customer info
          Row(
            children: [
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
                ),
                child: Center(
                  child: Text(
                    customerName[0].toUpperCase(),
                    style: AppTextStyle.titleSmall.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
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
                      customerName,
                      style: AppTextStyle.bodyMedium.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 12.sp,
                          color: AppColors.grey600,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Due: $dueDate',
                          style: AppTextStyle.bodySmall.copyWith(
                            color: AppColors.grey600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: 16.h),
          
          // Action buttons
          Row(
            children: [
              Expanded(
                child: CustomButton.outline(
                  text: 'View Details',
                  size: ButtonSize.small,
                  color: AppColors.primary,
                  onPressed: () {
                    Get.snackbar('Payment Details', 'View payment details for $paymentId');
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: CustomButton.filled(
                  text: 'Mark Paid',
                  size: ButtonSize.small,
                  color: AppColors.success,
                  onPressed: () {
                    Get.snackbar('Payment Updated', 'Payment $paymentId marked as paid');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}