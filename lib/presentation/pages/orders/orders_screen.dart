import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int _selectedStatus = 0;
  final _searchController = TextEditingController();

  static const _statuses = [
    'All',
    'Pending',
    'Confirmed',
    'Preparing',
    'Out for Delivery',
    'Delivered',
    'Cancelled',
    'Returned',
  ];

  static const _statusColors = [
    AppColors.primary,
    AppColors.pending,
    AppColors.confirmed,
    AppColors.preparing,
    AppColors.outForDelivery,
    AppColors.delivered,
    AppColors.cancelled,
    AppColors.returned,
  ];

  static const _statusIcons = [
    Icons.list_alt_rounded,
    Icons.schedule_rounded,
    Icons.check_circle_outline_rounded,
    Icons.restaurant_rounded,
    Icons.delivery_dining_rounded,
    Icons.task_alt_rounded,
    Icons.cancel_outlined,
    Icons.assignment_return_outlined,
  ];

  // Mock order data
  final _orders = [
    {'id': '1024', 'customer': 'Sarah Johnson', 'items': '3 items', 'amount': 75.00, 'status': 0, 'time': '2:30 PM', 'meal': 'Lunch', 'payment': 'Paid'},
    {'id': '1023', 'customer': 'Mike Chen', 'items': '1 item', 'amount': 25.00, 'status': 1, 'time': '2:15 PM', 'meal': 'Snacks', 'payment': 'COD'},
    {'id': '1022', 'customer': 'Emily Davis', 'items': '5 items', 'amount': 125.00, 'status': 2, 'time': '1:50 PM', 'meal': 'Dinner', 'payment': 'Paid'},
    {'id': '1021', 'customer': 'Alex Rivera', 'items': '2 items', 'amount': 50.00, 'status': 3, 'time': '1:30 PM', 'meal': 'Lunch', 'payment': 'COD'},
    {'id': '1020', 'customer': 'Lisa Thompson', 'items': '4 items', 'amount': 100.00, 'status': 4, 'time': '12:45 PM', 'meal': 'Breakfast', 'payment': 'Paid'},
    {'id': '1019', 'customer': 'David Wilson', 'items': '2 items', 'amount': 60.00, 'status': 5, 'time': '11:30 AM', 'meal': 'Lunch', 'payment': 'Paid'},
    {'id': '1018', 'customer': 'Anna Brown', 'items': '1 item', 'amount': 35.00, 'status': 6, 'time': '10:00 AM', 'meal': 'Breakfast', 'payment': 'COD'},
    {'id': '1017', 'customer': 'James Lee', 'items': '3 items', 'amount': 90.00, 'status': 0, 'time': '9:15 AM', 'meal': 'Dinner', 'payment': 'Paid'},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSummaryRow(),
          SizedBox(height: 12.h),
          _buildStatusTabs(),
          SizedBox(height: 12.h),
          _buildSearchBar(),
          SizedBox(height: 8.h),
          _buildOrdersList(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      toolbarHeight: 60.h,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Orders',
            style: AppTextStyle.titleLarge.copyWith(
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            '8 orders today',
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey600,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 16.w),
          decoration: BoxDecoration(
            color: AppColors.grey50,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: IconButton(
            icon: Icon(Icons.tune_rounded, color: AppColors.grey700, size: 22.sp),
            onPressed: () {
              Get.snackbar('Filter', 'Advanced filters coming soon',
                  snackPosition: SnackPosition.BOTTOM);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
      child: Row(
        children: [
          _buildMiniStat('Pending', '3', AppColors.pending),
          SizedBox(width: 10.w),
          _buildMiniStat('In Progress', '2', AppColors.preparing),
          SizedBox(width: 10.w),
          _buildMiniStat('Delivered', '2', AppColors.delivered),
          SizedBox(width: 10.w),
          _buildMiniStat('Cancelled', '1', AppColors.cancelled),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String label, String count, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.grey200, width: 1),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: AppTextStyle.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18.sp,
                color: color,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: AppTextStyle.caption.copyWith(
                color: AppColors.grey500,
                fontSize: 9.sp,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTabs() {
    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: _statuses.length,
        separatorBuilder: (_, __) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          final isSelected = _selectedStatus == index;
          final color = _statusColors[index];

          return GestureDetector(
            onTap: () => setState(() => _selectedStatus = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? color : AppColors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? color : AppColors.grey200,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSelected) ...[
                    Icon(
                      _statusIcons[index],
                      size: 14.sp,
                      color: AppColors.white,
                    ),
                    SizedBox(width: 5.w),
                  ],
                  Text(
                    _statuses[index],
                    style: AppTextStyle.labelSmall.copyWith(
                      color: isSelected ? AppColors.white : AppColors.grey700,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: AppColors.grey400, size: 20.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: AppTextStyle.bodyMedium.copyWith(fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: 'Search by name or order ID...',
                hintStyle: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.grey400,
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersList() {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 100.h),
        itemCount: _orders.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) => _buildOrderCard(_orders[index], index),
      ),
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order, int index) {
    final statusIdx = order['status'] as int;
    final statusLabel = _statuses[statusIdx + 1]; // +1 because "All" is index 0
    final statusColor = _statusColors[statusIdx + 1];
    final statusIcon = _statusIcons[statusIdx + 1];
    final isPaid = order['payment'] == 'Paid';

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Get.toNamed(AppRoutes.ORDER_DETAILS, arguments: index),
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.grey200, width: 1),
          ),
          child: Column(
            children: [
              // Top row: Order ID + Status badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.grey50,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(color: AppColors.grey200, width: 1),
                        ),
                        child: Text(
                          '#${order['id']}',
                          style: AppTextStyle.labelSmall.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        order['time'] as String,
                        style: AppTextStyle.caption.copyWith(
                          color: AppColors.grey400,
                          fontSize: 11.sp,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, size: 12.sp, color: statusColor),
                        SizedBox(width: 4.w),
                        Text(
                          statusLabel,
                          style: AppTextStyle.labelSmall.copyWith(
                            color: statusColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 10.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // Middle row: Customer info
              Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Center(
                      child: Text(
                        (order['customer'] as String).substring(0, 1),
                        style: AppTextStyle.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 16.sp,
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
                          order['customer'] as String,
                          style: AppTextStyle.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Row(
                          children: [
                            Icon(Icons.restaurant_outlined,
                                size: 12.sp, color: AppColors.grey400),
                            SizedBox(width: 4.w),
                            Text(
                              '${order['items']} · ${order['meal']}',
                              style: AppTextStyle.caption.copyWith(
                                color: AppColors.grey500,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${(order['amount'] as double).toStringAsFixed(2)}',
                        style: AppTextStyle.titleSmall.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: isPaid ? AppColors.successSoft : AppColors.warningSoft,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        child: Text(
                          order['payment'] as String,
                          style: AppTextStyle.labelSmall.copyWith(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                            color: isPaid ? AppColors.success : AppColors.warning,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
