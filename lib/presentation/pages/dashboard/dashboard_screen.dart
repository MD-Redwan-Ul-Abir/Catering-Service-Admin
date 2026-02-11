import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/global_search.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

  /// How far (in pixels) the user scrolls before the app bar is fully green.
  static const double _scrollThreshold = 30.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _scrollOffset.value = _scrollController.offset;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(Duration(seconds: 1));
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeaderSection(),
              SizedBox(height: 24.h),
              _buildDateFilter(),
              SizedBox(height: 24.h),
              _buildStatsOverview(),
              SizedBox(height: 32.h),
              _buildQuickInsights(),
              SizedBox(height: 32.h),
              _buildRecentOrders(),
              SizedBox(height: 100.h),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(70.h),
      child: ValueListenableBuilder<double>(
        valueListenable: _scrollOffset,
        builder: (context, scrollOffset, child) {
          final t = (scrollOffset / _scrollThreshold).clamp(0.0, 1.0);

          // Interpolate colors from white → dark navy as user scrolls
          final bgColor = Color.lerp(AppColors.white, AppColors.darkNavy, t)!;
          final titleColor = Color.lerp(
            AppColors.textPrimary,
            AppColors.white,
            t,
          )!;
          final subtitleColor = Color.lerp(
            AppColors.grey600,
            AppColors.white.withValues(alpha: 0.7),
            t,
          )!;
          final iconColor = Color.lerp(AppColors.grey700, AppColors.white, t)!;
          final iconBgColor = Color.lerp(
            AppColors.grey50,
            AppColors.white.withValues(alpha: 0.12),
            t,
          )!;
          final badgeBorderColor = Color.lerp(
            AppColors.white,
            AppColors.darkNavy,
            t,
          )!;

          return AppBar(
            backgroundColor: bgColor,
            elevation: t > 0.5 ? 2 : 0,
            shadowColor: AppColors.darkNavy.withValues(alpha: 0.3),
            toolbarHeight: 70.h,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard',
                  style: AppTextStyle.titleLarge.copyWith(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: titleColor,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Thursday, Feb 05, 2026',
                  style: AppTextStyle.bodySmall.copyWith(
                    color: subtitleColor,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
            actions: [
              Container(
                margin: EdgeInsets.only(right: 8.w),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.search_rounded,
                    color: iconColor,
                    size: 22.sp,
                  ),
                  onPressed: () => showGlobalSearch(context),
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 16.w),
                    decoration: BoxDecoration(
                      color: iconBgColor,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.notifications_outlined,
                        color: iconColor,
                        size: 22.sp,
                      ),
                      onPressed: () => Get.toNamed(AppRoutes.NOTIFICATIONS),
                    ),
                  ),
                  Positioned(
                    right: 12.w,
                    top: 8.h,
                    child: Container(
                      width: 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        border: Border.all(color: badgeBorderColor, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning, Admin',
                  style: AppTextStyle.headlineSmall.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Here\'s your business overview',
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    _buildStatusIndicator(
                      label: 'Active Orders',
                      value: '12',
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 20.w),
                    _buildStatusIndicator(
                      label: 'Pending',
                      value: '5',
                      color: AppColors.warning,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              Icons.insights_rounded,
              size: 32.sp,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusIndicator({
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8.w,
          height: 8.h,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6.w),
        Text(
          '$value $label',
          style: AppTextStyle.bodySmall.copyWith(
            color: AppColors.grey700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildDateFilter() {
    return SizedBox(
      height: 44.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          SizedBox(width: 20.w),
          _buildFilterChip('Today', true),
          SizedBox(width: 8.w),
          _buildFilterChip('Yesterday', false),
          SizedBox(width: 8.w),
          _buildFilterChip('This Week', false),
          SizedBox(width: 8.w),
          _buildFilterChip('This Month', false),
          SizedBox(width: 8.w),
          _buildFilterChip('Custom', false, icon: Icons.calendar_today_rounded),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, {IconData? icon}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.grey200,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16.sp,
              color: isSelected ? AppColors.white : AppColors.grey700,
            ),
            SizedBox(width: 6.w),
          ],
          Text(
            label,
            style: AppTextStyle.bodySmall.copyWith(
              color: isSelected ? AppColors.white : AppColors.grey700,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Overview',
            style: AppTextStyle.titleLarge.copyWith(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Total Served',
                      value: '124',
                      subtitle: 'Items today',
                      icon: Icons.restaurant_outlined,
                      color: AppColors.primary,
                      trend: '+12.5%',
                      isPositive: true,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Total Income',
                      value: '\$2,450',
                      subtitle: 'Revenue',
                      icon: Icons.attach_money_outlined,
                      color: AppColors.success,
                      trend: '+8.2%',
                      isPositive: true,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      title: 'Net Profit',
                      value: '\$1,890',
                      subtitle: 'After costs',
                      icon: Icons.trending_up_outlined,
                      color: AppColors.info,
                      trend: '+15.3%',
                      isPositive: true,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildStatCard(
                      title: 'Pending',
                      value: '\$560',
                      subtitle: 'To collect',
                      icon: Icons.schedule_outlined,
                      color: AppColors.warning,
                      trend: '-3.1%',
                      isPositive: false,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String trend,
    required bool isPositive,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(icon, size: 18.sp, color: color),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: isPositive
                      ? AppColors.success.withOpacity(0.1)
                      : AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isPositive
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: 10.sp,
                      color: isPositive ? AppColors.success : AppColors.error,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      trend,
                      style: AppTextStyle.caption.copyWith(
                        fontSize: 10.sp,
                        color: isPositive ? AppColors.success : AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey600,
              fontSize: 11.sp,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            value,
            style: AppTextStyle.headlineSmall.copyWith(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            subtitle,
            style: AppTextStyle.caption.copyWith(
              color: AppColors.grey500,
              fontSize: 10.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInsights() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quick Insights',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      'Details',
                      style: AppTextStyle.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 14.sp,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.grey200, width: 1),
          ),
          child: Column(
            children: [
              _buildInsightRow(
                icon: Icons.shopping_bag_outlined,
                label: 'Orders Completed',
                value: '45',
                percentage: 75,
                color: AppColors.primary,
              ),
              SizedBox(height: 16.h),
              _buildInsightRow(
                icon: Icons.schedule_outlined,
                label: 'In Progress',
                value: '12',
                percentage: 20,
                color: AppColors.warning,
              ),
              SizedBox(height: 16.h),
              _buildInsightRow(
                icon: Icons.cancel_outlined,
                label: 'Cancelled',
                value: '3',
                percentage: 5,
                color: AppColors.error,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInsightRow({
    required IconData icon,
    required String label,
    required String value,
    required double percentage,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 20.sp, color: color),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        label,
                        style: AppTextStyle.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        value,
                        style: AppTextStyle.titleSmall.copyWith(
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4.r),
                    child: LinearProgressIndicator(
                      value: percentage / 100,
                      backgroundColor: color.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                      minHeight: 6.h,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ======================== RECENT ORDERS SECTION ========================

  Widget _buildRecentOrders() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Orders',
                    style: AppTextStyle.titleLarge.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '5 orders today',
                    style: AppTextStyle.caption.copyWith(
                      color: AppColors.grey500,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: () => Get.toNamed(AppRoutes.ORDERS),
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View All',
                        style: AppTextStyle.labelMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 14.sp,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),

        // Orders Card Container
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.grey200, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withOpacity(0.04),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Table Header
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 56.w,
                      child: Text(
                        'Order',
                        style: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.grey600,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Customer',
                        style: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.grey600,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 70.w,
                      child: Text(
                        'Status',
                        style: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.grey600,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 54.w,
                      child: Text(
                        'Amount',
                        style: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.grey600,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.sp,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              ),

              // Order Rows
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: 5,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: AppColors.grey100,
                  indent: 16.w,
                  endIndent: 16.w,
                ),
                itemBuilder: (context, index) => _buildOrderRow(index),
              ),

              // Footer
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  color: AppColors.grey50.withOpacity(0.5),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                  border: Border(
                    top: BorderSide(color: AppColors.grey200, width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            child: Icon(
                              Icons.receipt_long_outlined,
                              size: 14.sp,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Flexible(
                            child: Text(
                              'Showing 5 of 60 orders',
                              style: AppTextStyle.caption.copyWith(
                                color: AppColors.grey500,
                                fontSize: 11.sp,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Total: ',
                          style: AppTextStyle.bodySmall.copyWith(
                            color: AppColors.grey600,
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                          ),
                        ),
                        Text(
                          '\$375',
                          style: AppTextStyle.titleSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderRow(int index) {
    final customerNames = [
      'Sarah Johnson',
      'Mike Chen',
      'Emily Davis',
      'Alex Rivera',
      'Lisa Thompson',
    ];
    final itemCounts = ['3 items', '1 item', '5 items', '2 items', '4 items'];
    final times = ['2:30 PM', '2:15 PM', '1:50 PM', '1:30 PM', '12:45 PM'];
    final amounts = ['\$75', '\$25', '\$125', '\$50', '\$100'];
    final statuses = [
      'Pending',
      'Confirmed',
      'Preparing',
      'Delivery',
      'Delivered',
    ];
    final statusColors = [
      AppColors.warning,
      AppColors.info,
      AppColors.preparing,
      AppColors.outForDelivery,
      AppColors.success,
    ];
    final statusBgColors = [
      AppColors.warningSoft,
      AppColors.infoSoft,
      AppColors.preparingLight,
      AppColors.outForDeliveryLight,
      AppColors.successSoft,
    ];
    final statusIcons = [
      Icons.schedule_rounded,
      Icons.check_circle_outline_rounded,
      Icons.restaurant_rounded,
      Icons.delivery_dining_rounded,
      Icons.task_alt_rounded,
    ];

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Navigate to order details
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              // Order Number
              SizedBox(
                width: 56.w,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.grey50,
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(color: AppColors.grey200, width: 1),
                  ),
                  child: Text(
                    '#${index + 1001}',
                    style: AppTextStyle.labelSmall.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      fontSize: 10.sp,
                      letterSpacing: 0,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              SizedBox(width: 10.w),

              // Customer Info
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customerNames[index],
                      style: AppTextStyle.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.sp,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 11.sp,
                          color: AppColors.grey400,
                        ),
                        SizedBox(width: 3.w),
                        Flexible(
                          child: Text(
                            '${times[index]} · ${itemCounts[index]}',
                            style: AppTextStyle.caption.copyWith(
                              color: AppColors.grey500,
                              fontSize: 10.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),

              // Status Badge
              SizedBox(
                width: 70.w,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: statusBgColors[index],
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: statusColors[index].withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          statusIcons[index],
                          size: 9.sp,
                          color: statusColors[index],
                        ),
                        SizedBox(width: 3.w),
                        Flexible(
                          child: Text(
                            statuses[index],
                            style: AppTextStyle.labelSmall.copyWith(
                              color: statusColors[index],
                              fontWeight: FontWeight.w600,
                              fontSize: 8.sp,
                              letterSpacing: 0,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8.w),

              // Amount + Payment Type
              SizedBox(
                width: 54.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      amounts[index],
                      style: AppTextStyle.titleSmall.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        fontSize: 13.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 3.h),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 5.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: index % 2 == 0
                            ? AppColors.successSoft
                            : AppColors.warningSoft,
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: Text(
                        index % 2 == 0 ? 'Paid' : 'COD',
                        style: AppTextStyle.labelSmall.copyWith(
                          fontSize: 8.sp,
                          fontWeight: FontWeight.w600,
                          color: index % 2 == 0
                              ? AppColors.success
                              : AppColors.warning,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
