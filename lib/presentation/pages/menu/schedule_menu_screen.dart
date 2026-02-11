import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';

class ScheduleMenuScreen extends StatefulWidget {
  const ScheduleMenuScreen({super.key});

  @override
  State<ScheduleMenuScreen> createState() => _ScheduleMenuScreenState();
}

class _ScheduleMenuScreenState extends State<ScheduleMenuScreen> {
  DateTime _selectedDate = DateTime.now();
  int? _selectedMenuIndex;
  final _priceController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Next 7 days including today
  late final List<DateTime> _availableDates;

  // Same menu data as menu_list_screen
  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Grilled Chicken Salad',
      'category': 'Lunch',
      'price': 18.50,
      'rating': 4.8,
      'isAvailable': true,
      'description': 'Fresh greens with grilled chicken breast',
    },
    {
      'name': 'Classic Pancakes',
      'category': 'Breakfast',
      'price': 12.00,
      'rating': 4.6,
      'isAvailable': true,
      'description': 'Fluffy pancakes with maple syrup & butter',
    },
    {
      'name': 'Beef Steak Dinner',
      'category': 'Dinner',
      'price': 32.00,
      'rating': 4.9,
      'isAvailable': true,
      'description': 'Premium cut with seasonal vegetables',
    },
    {
      'name': 'Avocado Toast',
      'category': 'Breakfast',
      'price': 10.50,
      'rating': 4.5,
      'isAvailable': false,
      'description': 'Sourdough bread with fresh avocado spread',
    },
    {
      'name': 'Caesar Wrap',
      'category': 'Lunch',
      'price': 14.00,
      'rating': 4.3,
      'isAvailable': true,
      'description': 'Crispy chicken with caesar dressing',
    },
    {
      'name': 'Pasta Carbonara',
      'category': 'Dinner',
      'price': 22.00,
      'rating': 4.7,
      'isAvailable': true,
      'description': 'Creamy pasta with bacon and parmesan',
    },
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _availableDates = List.generate(7, (i) => today.add(Duration(days: i)));
    _selectedDate = today;
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return AppColors.breakfast;
      case 'lunch':
        return AppColors.lunch;
      case 'dinner':
        return AppColors.dinner;
      default:
        return AppColors.primary;
    }
  }

  Color _getCategoryBgColor(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return AppColors.breakfastLight;
      case 'lunch':
        return AppColors.lunchLight;
      case 'dinner':
        return AppColors.dinnerLight;
      default:
        return AppColors.primary50;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'breakfast':
        return Icons.free_breakfast_rounded;
      case 'lunch':
        return Icons.lunch_dining_rounded;
      case 'dinner':
        return Icons.dinner_dining_rounded;
      default:
        return Icons.restaurant_rounded;
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedMenuIndex == null) {
      Get.snackbar(
        'Select Menu',
        'Please select a menu item to schedule',
        backgroundColor: AppColors.warning,
        colorText: AppColors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(16.w),
        borderRadius: 10.r,
        duration: Duration(seconds: 2),
      );
      return;
    }

    final menu = _menuItems[_selectedMenuIndex!];
    final dateStr = DateFormat('dd MMM yyyy').format(_selectedDate);

    Get.snackbar(
      'Scheduled',
      '${menu['name']} scheduled for $dateStr at \$${_priceController.text}',
      backgroundColor: AppColors.success,
      colorText: AppColors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: EdgeInsets.all(16.w),
      borderRadius: 10.r,
      duration: Duration(seconds: 2),
    );

    Future.delayed(Duration(seconds: 1), () => Get.back());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Schedule Menu',
        showBackButton: true,
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDateSelector(),
                    SizedBox(height: 6.h),
                    _buildMenuSection(),
                    SizedBox(height: 6.h),
                    _buildPriceSection(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  // ==================== DATE SELECTOR ====================
  Widget _buildDateSelector() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.calendar_today_rounded,
                size: 18.sp,
                color: AppColors.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'Select Date',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'Next 7 days',
                  style: AppTextStyle.caption.copyWith(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SizedBox(
            height: 82.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _availableDates.length,
              separatorBuilder: (_, __) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final date = _availableDates[index];
                final isSelected = _isSameDay(date, _selectedDate);
                final isToday = _isToday(date);

                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    width: 56.w,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.white,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : isToday
                                ? AppColors.primary.withOpacity(0.3)
                                : AppColors.grey200,
                        width: isSelected ? 1.5 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.25),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          DateFormat('EEE').format(date).toUpperCase(),
                          style: AppTextStyle.caption.copyWith(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.white.withOpacity(0.8)
                                : AppColors.grey500,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${date.day}',
                          style: AppTextStyle.titleLarge.copyWith(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? AppColors.white
                                : AppColors.textPrimary,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          DateFormat('MMM').format(date),
                          style: AppTextStyle.caption.copyWith(
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? AppColors.white.withOpacity(0.8)
                                : AppColors.grey400,
                          ),
                        ),
                        if (isToday && !isSelected) ...[
                          SizedBox(height: 2.h),
                          Container(
                            width: 4.w,
                            height: 4.h,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ==================== MENU SELECTION ====================
  Widget _buildMenuSection() {
    final availableMenus =
        _menuItems.where((m) => m['isAvailable'] == true).toList();

    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.restaurant_menu_rounded,
                size: 18.sp,
                color: AppColors.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'Select Menu',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Text(
                '${availableMenus.length} available',
                style: AppTextStyle.bodySmall.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.grey500,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          ...availableMenus.map((menu) {
            final actualIndex = _menuItems.indexOf(menu);
            return Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: _buildMenuSelectCard(menu, actualIndex),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildMenuSelectCard(Map<String, dynamic> item, int index) {
    final String name = item['name'];
    final String category = item['category'];
    final double price = item['price'];
    final double rating = item['rating'];
    final String description = item['description'];
    final bool isSelected = _selectedMenuIndex == index;

    final Color catColor = _getCategoryColor(category);
    final Color catBgColor = _getCategoryBgColor(category);

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMenuIndex = isSelected ? null : index;
          if (!isSelected) {
            _priceController.text = price.toStringAsFixed(2);
          }
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySoft : AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.grey200,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              // Selection indicator
              AnimatedContainer(
                duration: Duration(milliseconds: 200),
                width: 22.w,
                height: 22.h,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey300,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? Icon(
                        Icons.check_rounded,
                        size: 14.sp,
                        color: AppColors.white,
                      )
                    : null,
              ),
              SizedBox(width: 12.w),
              // Menu icon
              Container(
                width: 42.w,
                height: 42.h,
                decoration: BoxDecoration(
                  color: catBgColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  _getCategoryIcon(category),
                  size: 20.sp,
                  color: catColor,
                ),
              ),
              SizedBox(width: 12.w),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyle.titleSmall.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 3.h),
                    Text(
                      description,
                      style: AppTextStyle.bodySmall.copyWith(
                        fontSize: 11.sp,
                        color: AppColors.grey500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              // Price & category
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: AppTextStyle.titleSmall.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 12.sp,
                        color: AppColors.warning,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        '$rating',
                        style: AppTextStyle.caption.copyWith(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.grey600,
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

  // ==================== PRICE SECTION ====================
  Widget _buildPriceSection() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.attach_money_rounded,
                size: 18.sp,
                color: AppColors.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'Set Price',
                style: AppTextStyle.titleMedium.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          CustomTextField(
            label: 'Schedule Price (\$)',
            type: TextFieldType.decimal,
            controller: _priceController,
            hintText: '0.00',
            prefixIcon: Icons.attach_money_rounded,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a price';
              }
              final price = double.tryParse(value);
              if (price == null || price <= 0) {
                return 'Please enter a valid price';
              }
              return null;
            },
          ),
          SizedBox(height: 8.h),
          Text(
            'This price will be used for the scheduled date. You can set a different price from the original menu price.',
            style: AppTextStyle.bodySmall.copyWith(
              fontSize: 11.sp,
              color: AppColors.grey400,
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM BAR ====================
  Widget _buildBottomBar() {
    final hasSelection = _selectedMenuIndex != null;
    final selectedMenu =
        hasSelection ? _menuItems[_selectedMenuIndex!] : null;

    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 16.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.grey100, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Summary row
            if (hasSelection) ...[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 16.sp,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyle.bodySmall.copyWith(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                          ),
                          children: [
                            TextSpan(
                              text: selectedMenu!['name'],
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            TextSpan(text: ' on '),
                            TextSpan(
                              text: _isToday(_selectedDate)
                                  ? 'Today'
                                  : DateFormat('dd MMM').format(_selectedDate),
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
            ],
            CustomButton.filled(
              text: 'Save Schedule',
              size: ButtonSize.large,
              icon: Icons.check_rounded,
              isDisabled: !hasSelection,
              onPressed: hasSelection ? _onSave : null,
            ),
          ],
        ),
      ),
    );
  }
}
