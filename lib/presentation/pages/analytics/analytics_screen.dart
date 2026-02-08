import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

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
          'Analytics & Reports',
          style: AppTextStyle.titleLarge.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.file_download_outlined,
              color: AppColors.grey700,
              size: 22.sp,
            ),
            onPressed: () {
              Get.snackbar(
                'Export Report',
                'Report export coming soon',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            _buildDateRangeFilter(),
            SizedBox(height: 20.h),
            _buildSummaryCards(),
            SizedBox(height: 24.h),
            _buildRevenueChart(),
            SizedBox(height: 24.h),
            _buildOrdersChart(),
            SizedBox(height: 24.h),
            _buildCategoryBreakdown(),
            SizedBox(height: 24.h),
            _buildTopMenuItems(),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDateRangeFilter() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      height: 44.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFilterChip('Today', false),
          SizedBox(width: 8.w),
          _buildFilterChip('This Week', true),
          SizedBox(width: 8.w),
          _buildFilterChip('This Month', false),
          SizedBox(width: 8.w),
          _buildFilterChip('Last 3 Months', false),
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

  Widget _buildSummaryCards() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  title: 'Total Revenue',
                  value: '\$12,450',
                  trend: '+18.2%',
                  isPositive: true,
                  icon: Icons.attach_money_rounded,
                  color: AppColors.success,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildSummaryCard(
                  title: 'Total Orders',
                  value: '284',
                  trend: '+12.5%',
                  isPositive: true,
                  icon: Icons.shopping_bag_outlined,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  title: 'Avg Order Value',
                  value: '\$43.80',
                  trend: '+5.1%',
                  isPositive: true,
                  icon: Icons.trending_up_rounded,
                  color: AppColors.info,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildSummaryCard(
                  title: 'Cancelled',
                  value: '12',
                  trend: '-2.3%',
                  isPositive: true,
                  icon: Icons.cancel_outlined,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required String value,
    required String trend,
    required bool isPositive,
    required IconData icon,
    required Color color,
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
        ],
      ),
    );
  }

  Widget _buildRevenueChart() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Revenue Overview',
                style: AppTextStyle.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 16.sp,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  'Weekly',
                  style: AppTextStyle.caption.copyWith(
                    color: AppColors.grey700,
                    fontWeight: FontWeight.w500,
                    fontSize: 11.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          SizedBox(
            height: 200.h,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 2500,
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() < days.length) {
                          return Padding(
                            padding: EdgeInsets.only(top: 8.h),
                            child: Text(
                              days[value.toInt()],
                              style: AppTextStyle.caption.copyWith(
                                color: AppColors.grey500,
                                fontSize: 10.sp,
                              ),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40.w,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '\$${value.toInt()}',
                          style: AppTextStyle.caption.copyWith(
                            color: AppColors.grey400,
                            fontSize: 9.sp,
                          ),
                        );
                      },
                    ),
                  ),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 500,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: AppColors.grey100,
                    strokeWidth: 1,
                  ),
                ),
                barGroups: [
                  _makeBarGroup(0, 1800),
                  _makeBarGroup(1, 2100),
                  _makeBarGroup(2, 1500),
                  _makeBarGroup(3, 2300),
                  _makeBarGroup(4, 1900),
                  _makeBarGroup(5, 2450),
                  _makeBarGroup(6, 1200),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: AppColors.primary,
          width: 20.w,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(4.r),
            topRight: Radius.circular(4.r),
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersChart() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Status Distribution',
            style: AppTextStyle.titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 24.h),
          Row(
            children: [
              SizedBox(
                width: 140.w,
                height: 140.h,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 30.r,
                    sections: [
                      PieChartSectionData(
                        value: 45,
                        color: AppColors.delivered,
                        title: '45%',
                        titleStyle: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                        ),
                        radius: 35.r,
                      ),
                      PieChartSectionData(
                        value: 25,
                        color: AppColors.pending,
                        title: '25%',
                        titleStyle: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                        ),
                        radius: 35.r,
                      ),
                      PieChartSectionData(
                        value: 15,
                        color: AppColors.preparing,
                        title: '15%',
                        titleStyle: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                        ),
                        radius: 35.r,
                      ),
                      PieChartSectionData(
                        value: 10,
                        color: AppColors.cancelled,
                        title: '10%',
                        titleStyle: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                        ),
                        radius: 35.r,
                      ),
                      PieChartSectionData(
                        value: 5,
                        color: AppColors.returned,
                        title: '5%',
                        titleStyle: AppTextStyle.labelSmall.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                        ),
                        radius: 35.r,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 24.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLegendItem('Delivered', 128, AppColors.delivered),
                    SizedBox(height: 10.h),
                    _buildLegendItem('Pending', 71, AppColors.pending),
                    SizedBox(height: 10.h),
                    _buildLegendItem('Preparing', 43, AppColors.preparing),
                    SizedBox(height: 10.h),
                    _buildLegendItem('Cancelled', 28, AppColors.cancelled),
                    SizedBox(height: 10.h),
                    _buildLegendItem('Returned', 14, AppColors.returned),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, int count, Color color) {
    return Row(
      children: [
        Container(
          width: 10.w,
          height: 10.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            label,
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey700,
              fontSize: 12.sp,
            ),
          ),
        ),
        Text(
          '$count',
          style: AppTextStyle.titleSmall.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryBreakdown() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Revenue by Category',
            style: AppTextStyle.titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 20.h),
          _buildCategoryRow(
            category: 'Lunch',
            revenue: '\$5,240',
            percentage: 42,
            color: AppColors.lunch,
          ),
          SizedBox(height: 14.h),
          _buildCategoryRow(
            category: 'Dinner',
            revenue: '\$3,720',
            percentage: 30,
            color: AppColors.dinner,
          ),
          SizedBox(height: 14.h),
          _buildCategoryRow(
            category: 'Breakfast',
            revenue: '\$2,490',
            percentage: 20,
            color: AppColors.breakfast,
          ),
          SizedBox(height: 14.h),
          _buildCategoryRow(
            category: 'Snacks',
            revenue: '\$1,000',
            percentage: 8,
            color: AppColors.snacks,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow({
    required String category,
    required String revenue,
    required double percentage,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 10.w,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  category,
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Text(
              revenue,
              style: AppTextStyle.titleSmall.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 13.sp,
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
    );
  }

  Widget _buildTopMenuItems() {
    final items = [
      {'name': 'Chicken Biryani', 'orders': 68, 'revenue': '\$2,720'},
      {'name': 'Beef Steak', 'orders': 52, 'revenue': '\$2,600'},
      {'name': 'Caesar Salad', 'orders': 45, 'revenue': '\$1,350'},
      {'name': 'Grilled Fish', 'orders': 38, 'revenue': '\$1,520'},
      {'name': 'Pasta Carbonara', 'orders': 34, 'revenue': '\$1,190'},
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey200, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Menu Items',
            style: AppTextStyle.titleMedium.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 16.h),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Column(
              children: [
                if (index > 0)
                  Divider(height: 1, color: AppColors.grey100),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: Row(
                    children: [
                      Container(
                        width: 28.w,
                        height: 28.h,
                        decoration: BoxDecoration(
                          color: index < 3
                              ? AppColors.primary.withOpacity(0.1)
                              : AppColors.grey50,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Center(
                          child: Text(
                            '#${index + 1}',
                            style: AppTextStyle.labelSmall.copyWith(
                              color: index < 3
                                  ? AppColors.primary
                                  : AppColors.grey600,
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
                              '${item['orders']} orders',
                              style: AppTextStyle.caption.copyWith(
                                color: AppColors.grey500,
                                fontSize: 11.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        item['revenue'] as String,
                        style: AppTextStyle.titleSmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
