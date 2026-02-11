import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

class PendingPaymentsScreen extends StatefulWidget {
  const PendingPaymentsScreen({super.key});

  @override
  State<PendingPaymentsScreen> createState() => _PendingPaymentsScreenState();
}

class _PendingPaymentsScreenState extends State<PendingPaymentsScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = ['All', 'Overdue', 'Due Today', 'Upcoming'];

  final List<Map<String, dynamic>> _payments = [
    {
      'id': 'PAY-2001',
      'customer': 'Sarah Johnson',
      'order': 'ORD-1045',
      'amount': 185.00,
      'dueDate': DateTime.now().subtract(Duration(days: 2)),
      'method': 'Cash',
      'items': 3,
      'status': 'overdue',
    },
    {
      'id': 'PAY-2002',
      'customer': 'Michael Chen',
      'order': 'ORD-1048',
      'amount': 320.00,
      'dueDate': DateTime.now().subtract(Duration(days: 1)),
      'method': 'Online',
      'items': 5,
      'status': 'overdue',
    },
    {
      'id': 'PAY-2003',
      'customer': 'Emma Wilson',
      'order': 'ORD-1052',
      'amount': 95.50,
      'dueDate': DateTime.now(),
      'method': 'Cash',
      'items': 2,
      'status': 'due_today',
    },
    {
      'id': 'PAY-2004',
      'customer': 'James Brown',
      'order': 'ORD-1055',
      'amount': 450.00,
      'dueDate': DateTime.now(),
      'method': 'Online',
      'items': 8,
      'status': 'due_today',
    },
    {
      'id': 'PAY-2005',
      'customer': 'Olivia Davis',
      'order': 'ORD-1060',
      'amount': 210.00,
      'dueDate': DateTime.now().add(Duration(days: 1)),
      'method': 'Cash',
      'items': 4,
      'status': 'upcoming',
    },
    {
      'id': 'PAY-2006',
      'customer': 'William Taylor',
      'order': 'ORD-1063',
      'amount': 560.00,
      'dueDate': DateTime.now().add(Duration(days: 3)),
      'method': 'Online',
      'items': 10,
      'status': 'upcoming',
    },
  ];

  List<Map<String, dynamic>> get _filteredPayments {
    if (_selectedFilter == 0) return _payments;
    final statusMap = ['all', 'overdue', 'due_today', 'upcoming'];
    return _payments
        .where((p) => p['status'] == statusMap[_selectedFilter])
        .toList();
  }

  double get _totalDue =>
      _payments.fold(0.0, (sum, p) => sum + (p['amount'] as double));

  double get _overdueDue => _payments
      .where((p) => p['status'] == 'overdue')
      .fold(0.0, (sum, p) => sum + (p['amount'] as double));

  int get _overdueCount =>
      _payments.where((p) => p['status'] == 'overdue').length;

  int get _dueTodayCount =>
      _payments.where((p) => p['status'] == 'due_today').length;

  Color _getStatusColor(String status) {
    switch (status) {
      case 'overdue':
        return AppColors.error;
      case 'due_today':
        return AppColors.warning;
      case 'upcoming':
        return AppColors.info;
      default:
        return AppColors.grey;
    }
  }

  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'overdue':
        return AppColors.errorSoft;
      case 'due_today':
        return AppColors.warningSoft;
      case 'upcoming':
        return AppColors.infoSoft;
      default:
        return AppColors.grey50;
    }
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'overdue':
        return 'Overdue';
      case 'due_today':
        return 'Due Today';
      case 'upcoming':
        return 'Upcoming';
      default:
        return 'Pending';
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'overdue':
        return Icons.error_outline_rounded;
      case 'due_today':
        return Icons.schedule_rounded;
      case 'upcoming':
        return Icons.upcoming_rounded;
      default:
        return Icons.pending_actions_rounded;
    }
  }

  String _formatDueDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);
    final diff = d.difference(today).inDays;

    if (diff == 0) return 'Today';
    if (diff == -1) return 'Yesterday';
    if (diff == 1) return 'Tomorrow';
    if (diff < 0) return '${-diff} days ago';
    return DateFormat('dd MMM').format(date);
  }

  void _showMarkPaidDialog(Map<String, dynamic> payment) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56.w,
                height: 56.h,
                decoration: BoxDecoration(
                  color: AppColors.successSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_outline_rounded,
                  size: 28.sp,
                  color: AppColors.success,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Mark as Paid?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: AppTextStyle.bodyMedium.copyWith(
                    color: AppColors.grey500,
                    fontSize: 13.sp,
                  ),
                  children: [
                    TextSpan(text: 'Confirm payment of '),
                    TextSpan(
                      text:
                          '\$${(payment['amount'] as double).toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    TextSpan(text: ' from '),
                    TextSpan(
                      text: payment['customer'],
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: '?'),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton.outline(
                      text: 'Cancel',
                      size: ButtonSize.medium,
                      onPressed: () => Get.back(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton.success(
                      text: 'Confirm',
                      size: ButtonSize.medium,
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Payment Received',
                          '${payment['id']} marked as paid',
                          backgroundColor: AppColors.success,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 10.r,
                        );
                      },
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Pending Payments',
        showBackButton: true,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSummaryBar(),
          _buildFilterChips(),
          Expanded(child: _buildPaymentsList()),
        ],
      ),
    );
  }

  // ==================== SUMMARY BAR ====================
  Widget _buildSummaryBar() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
      child: Row(
        children: [
          _buildSummaryItem(
            label: 'Total Due',
            value: '\$${_totalDue.toStringAsFixed(0)}',
            icon: Icons.account_balance_wallet_rounded,
            color: AppColors.primary,
          ),
          SizedBox(width: 10.w),
          _buildSummaryItem(
            label: 'Overdue',
            value: '\$${_overdueDue.toStringAsFixed(0)}',
            icon: Icons.warning_amber_rounded,
            color: AppColors.error,
          ),
          SizedBox(width: 10.w),
          _buildSummaryItem(
            label: 'Due Today',
            value: '$_dueTodayCount',
            icon: Icons.today_rounded,
            color: AppColors.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.12), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18.sp, color: color),
            SizedBox(height: 6.h),
            Text(
              value,
              style: AppTextStyle.titleMedium.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              label,
              style: AppTextStyle.caption.copyWith(
                fontSize: 9.sp,
                color: color.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== FILTER CHIPS ====================
  Widget _buildFilterChips() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.only(bottom: 14.h, top: 4.h),
      child: SizedBox(
        height: 36.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: _filters.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            final isSelected = _selectedFilter == index;
            // Count for badge
            int count;
            switch (index) {
              case 1:
                count = _overdueCount;
                break;
              case 2:
                count = _dueTodayCount;
                break;
              case 3:
                count = _payments
                    .where((p) => p['status'] == 'upcoming')
                    .length;
                break;
              default:
                count = _payments.length;
            }

            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = index),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey200,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _filters[index],
                      style: AppTextStyle.labelMedium.copyWith(
                        color:
                            isSelected ? AppColors.white : AppColors.grey600,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 12.sp,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.white.withOpacity(0.2)
                            : AppColors.grey100,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        '$count',
                        style: AppTextStyle.caption.copyWith(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: isSelected
                              ? AppColors.white
                              : AppColors.grey500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ==================== PAYMENTS LIST ====================
  Widget _buildPaymentsList() {
    final payments = _filteredPayments;

    if (payments.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 24.h),
      itemCount: payments.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, i) => _buildPaymentCard(payments[i]),
    );
  }

  Widget _buildPaymentCard(Map<String, dynamic> payment) {
    final String id = payment['id'];
    final String customer = payment['customer'];
    final String order = payment['order'];
    final double amount = payment['amount'];
    final DateTime dueDate = payment['dueDate'];
    final String method = payment['method'];
    final int items = payment['items'];
    final String status = payment['status'];

    final Color statusColor = _getStatusColor(status);
    final Color statusBgColor = _getStatusBgColor(status);
    final String initials = customer.split(' ').map((w) => w[0]).join();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.grey100, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 12.h),
            child: Column(
              children: [
                // Top row: customer + amount
                Row(
                  children: [
                    // Avatar
                    Container(
                      width: 42.w,
                      height: 42.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            statusColor.withOpacity(0.7),
                            statusColor,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: Text(
                          initials,
                          style: AppTextStyle.labelMedium.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Customer info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            customer,
                            style: AppTextStyle.titleSmall.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            '$order  |  $items items',
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 11.sp,
                              color: AppColors.grey500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Amount
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$${amount.toStringAsFixed(2)}',
                          style: AppTextStyle.titleMedium.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 7.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: statusBgColor,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getStatusIcon(status),
                                size: 10.sp,
                                color: statusColor,
                              ),
                              SizedBox(width: 3.w),
                              Text(
                                _getStatusLabel(status),
                                style: AppTextStyle.caption.copyWith(
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w600,
                                  color: statusColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Bottom bar
          Container(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
            decoration: BoxDecoration(
              color: AppColors.grey50,
              border: Border(
                top: BorderSide(color: AppColors.grey100, width: 1),
              ),
            ),
            child: Row(
              children: [
                // Due date
                Icon(
                  Icons.schedule_rounded,
                  size: 13.sp,
                  color: statusColor,
                ),
                SizedBox(width: 4.w),
                Text(
                  _formatDueDate(dueDate),
                  style: AppTextStyle.caption.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
                SizedBox(width: 14.w),
                // Method
                Icon(
                  method == 'Cash'
                      ? Icons.money_rounded
                      : Icons.credit_card_rounded,
                  size: 13.sp,
                  color: AppColors.grey400,
                ),
                SizedBox(width: 4.w),
                Text(
                  method,
                  style: AppTextStyle.caption.copyWith(
                    fontSize: 11.sp,
                    color: AppColors.grey500,
                  ),
                ),
                SizedBox(width: 14.w),
                // ID
                Text(
                  id,
                  style: AppTextStyle.caption.copyWith(
                    fontSize: 10.sp,
                    color: AppColors.grey400,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                // Mark paid button
                GestureDetector(
                  onTap: () => _showMarkPaidDialog(payment),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          size: 12.sp,
                          color: AppColors.white,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Mark Paid',
                          style: AppTextStyle.caption.copyWith(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80.w,
              height: 80.h,
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_outline_rounded,
                size: 40.sp,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'All Caught Up!',
              style: AppTextStyle.titleMedium.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'No pending payments in this category',
              style: AppTextStyle.bodySmall.copyWith(
                fontSize: 13.sp,
                color: AppColors.grey400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
