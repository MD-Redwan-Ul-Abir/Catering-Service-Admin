import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class MenuListScreen extends StatefulWidget {
  const MenuListScreen({super.key});

  @override
  State<MenuListScreen> createState() => _MenuListScreenState();
}

class _MenuListScreenState extends State<MenuListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedCategoryIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final RxInt _currentTabIndex = 0.obs;

  final List<String> _categories = ['All', 'Breakfast', 'Lunch', 'Dinner'];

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

  // Sample scheduled meals data
  final List<Map<String, dynamic>> _scheduledMeals = [
    {
      'date': '2026-02-10',
      'mealType': 'Breakfast',
      'menuName': 'Classic Pancakes',
      'quantity': 50,
      'status': 'scheduled',
    },
    {
      'date': '2026-02-10',
      'mealType': 'Lunch',
      'menuName': 'Grilled Chicken Salad',
      'quantity': 75,
      'status': 'scheduled',
    },
    {
      'date': '2026-02-09',
      'mealType': 'Dinner',
      'menuName': 'Beef Steak Dinner',
      'quantity': 40,
      'status': 'completed',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      _currentTabIndex.value = _tabController.index;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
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

  int _getCategoryCount(String category) {
    if (category == 'All') return _menuItems.length;
    return _menuItems.where((item) => item['category'] == category).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildMenuTab(), _buildScheduleTab()],
            ),
          ),
        ],
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      toolbarHeight: 60.h,
      title: Text(
        'Menu Management',
        style: AppTextStyle.titleLarge.copyWith(
          fontSize: 22.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),

      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.h),
        child: Container(height: 1.h, color: AppColors.grey100),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.white,
      child: TabBar(
        controller: _tabController,
        indicatorColor: AppColors.primary,
        indicatorWeight: 3.h,
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.grey500,
        labelStyle: AppTextStyle.labelLarge.copyWith(
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTextStyle.labelLarge.copyWith(
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.restaurant_menu_rounded, size: 18.sp),
                SizedBox(width: 6.w),
                Text('Menus'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.calendar_today_rounded, size: 18.sp),
                SizedBox(width: 6.w),
                Text('Schedules'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== MENU TAB ====================
  Widget _buildMenuTab() {
    return Column(
      children: [
        // _buildSearchBar(),
        _buildCategoryFilter(),
        _buildMealSummary(),
        Expanded(child: _buildMenuList()),
      ],
    );
  }

  // Widget _buildSearchBar() {
  //   return Container(
  //     color: AppColors.white,
  //     padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 14.h),
  //     child: CustomTextField(
  //       controller: _searchController,
  //       type: TextFieldType.search,
  //       hintText: 'Search menu items...',
  //       onChanged: (_) => setState(() {}),
  //     ),
  //   );
  // }

  Widget _buildCategoryFilter() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.only(bottom: 14.h, top: 14.h),
      child: SizedBox(
        height: 40.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: _categories.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (context, index) {
            final bool isSelected = _selectedCategoryIndex == index;
            final String categoryName = _categories[index];

            return GestureDetector(
              onTap: () => setState(() => _selectedCategoryIndex = index),
              child: Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey200,
                    width: 1,
                  ),
                ),
                child: Text(
                  categoryName,
                  style: AppTextStyle.labelMedium.copyWith(
                    color: isSelected ? AppColors.white : AppColors.grey600,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMealSummary() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 4.h),
      child: Row(
        children: [
          _buildMealCount(
            'Breakfast',
            _getCategoryCount('Breakfast'),
            AppColors.breakfast,
            AppColors.breakfastLight,
            Icons.free_breakfast_rounded,
          ),
          SizedBox(width: 10.w),
          _buildMealCount(
            'Lunch',
            _getCategoryCount('Lunch'),
            AppColors.lunch,
            AppColors.lunchLight,
            Icons.lunch_dining_rounded,
          ),
          SizedBox(width: 10.w),
          _buildMealCount(
            'Dinner',
            _getCategoryCount('Dinner'),
            AppColors.dinner,
            AppColors.dinnerLight,
            Icons.dinner_dining_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildMealCount(
    String label,
    int count,
    Color color,
    Color bgColor,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: color.withOpacity(0.2), width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20.sp, color: color),
            SizedBox(height: 4.h),
            Text(
              '$count',
              style: AppTextStyle.titleMedium.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              label,
              style: AppTextStyle.caption.copyWith(
                fontSize: 10.sp,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuList() {
    List<Map<String, dynamic>> filteredItems = _menuItems;

    if (_selectedCategoryIndex > 0) {
      final selectedCategory = _categories[_selectedCategoryIndex];
      filteredItems = _menuItems
          .where((item) => item['category'] == selectedCategory)
          .toList();
    }

    if (_searchController.text.isNotEmpty) {
      filteredItems = filteredItems
          .where(
            (item) => item['name'].toString().toLowerCase().contains(
              _searchController.text.toLowerCase(),
            ),
          )
          .toList();
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 90.h),
      itemCount: filteredItems.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) => _buildMenuCard(filteredItems[index]),
    );
  }

  Widget _buildMenuCard(Map<String, dynamic> item) {
    final String name = item['name'];
    final String category = item['category'];
    final double price = item['price'];
    final double rating = item['rating'];
    final bool isAvailable = item['isAvailable'];
    final String description = item['description'];

    final Color categoryColor = _getCategoryColor(category);
    final Color categoryBgColor = _getCategoryBgColor(category);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey100, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.03),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: AppTextStyle.titleMedium.copyWith(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            description,
                            style: AppTextStyle.bodySmall.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.grey500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    _buildPopupMenu(_menuItems.indexOf(item)),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: categoryBgColor,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 5.w,
                            height: 5.h,
                            decoration: BoxDecoration(
                              color: categoryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Text(
                            category,
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: categoryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.star_rounded,
                      size: 14.sp,
                      color: AppColors.warning,
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      rating.toString(),
                      style: AppTextStyle.caption.copyWith(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey700,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '\$$price',
                      style: AppTextStyle.titleMedium.copyWith(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(14.r),
                bottomRight: Radius.circular(14.r),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 6.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: isAvailable ? AppColors.success : AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 6.w),
                Text(
                  isAvailable ? 'Available' : 'Not Available',
                  style: AppTextStyle.caption.copyWith(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w600,
                    color: isAvailable ? AppColors.success : AppColors.error,
                  ),
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.EDIT_MENU,
                      arguments: _menuItems.indexOf(item),
                    );
                  },
                  borderRadius: BorderRadius.circular(6.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 13.sp,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          'Edit',
                          style: AppTextStyle.caption.copyWith(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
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

  Widget _buildPopupMenu(int index) {
    return SizedBox(
      width: 28.w,
      height: 28.h,
      child: PopupMenuButton<String>(
        padding: EdgeInsets.zero,
        icon: Icon(
          Icons.more_vert_rounded,
          size: 18.sp,
          color: AppColors.grey400,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        elevation: 3,
        color: AppColors.white,
        surfaceTintColor: Colors.transparent,
        offset: Offset(0, 32.h),
        onSelected: (String result) {
          if (result == 'edit') {
            Get.toNamed(AppRoutes.EDIT_MENU, arguments: index);
          } else if (result == 'delete') {
            _showDeleteDialog(index);
          }
        },
        itemBuilder: (BuildContext context) => [
          PopupMenuItem<String>(
            value: 'edit',
            height: 42.h,
            child: Row(
              children: [
                Icon(
                  Icons.edit_outlined,
                  size: 18.sp,
                  color: AppColors.grey600,
                ),
                SizedBox(width: 10.w),
                Text(
                  'Edit',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: 'delete',
            height: 42.h,
            child: Row(
              children: [
                Icon(
                  Icons.delete_outline_rounded,
                  size: 18.sp,
                  color: AppColors.error,
                ),
                SizedBox(width: 10.w),
                Text(
                  'Delete',
                  style: AppTextStyle.bodyMedium.copyWith(
                    fontSize: 13.sp,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== SCHEDULE TAB ====================
  Widget _buildScheduleTab() {
    return Column(
      children: [
        _buildScheduleHeader(),
        Expanded(child: _buildScheduleList()),
      ],
    );
  }

  Widget _buildScheduleHeader() {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scheduled Meals',
                      style: AppTextStyle.titleMedium.copyWith(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      '${_scheduledMeals.where((m) => m['status'] == 'scheduled').length} upcoming schedules',
                      style: AppTextStyle.bodySmall.copyWith(
                        fontSize: 12.sp,
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList() {
    final upcomingSchedules = _scheduledMeals
        .where((m) => m['status'] == 'scheduled')
        .toList();
    final completedSchedules = _scheduledMeals
        .where((m) => m['status'] == 'completed')
        .toList();

    return ListView(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 90.h),
      children: [
        if (upcomingSchedules.isNotEmpty) ...[
          _buildSectionHeader('Upcoming Schedules'),
          SizedBox(height: 10.h),
          ...upcomingSchedules.map(
            (schedule) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildScheduleCard(schedule),
            ),
          ),
        ],
        if (completedSchedules.isNotEmpty) ...[
          SizedBox(height: 12.h),
          _buildSectionHeader('Previous Schedules'),
          SizedBox(height: 10.h),
          ...completedSchedules.map(
            (schedule) => Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildScheduleCard(schedule),
            ),
          ),
        ],
        if (_scheduledMeals.isEmpty) _buildEmptyScheduleState(),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: AppTextStyle.titleSmall.copyWith(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildScheduleCard(Map<String, dynamic> schedule) {
    final String date = schedule['date'];
    final String mealType = schedule['mealType'];
    final String menuName = schedule['menuName'];
    final int quantity = schedule['quantity'];
    final String status = schedule['status'];

    final Color mealColor = _getCategoryColor(mealType);
    final Color mealBgColor = _getCategoryBgColor(mealType);
    final bool isCompleted = status == 'completed';

    // Parse date parts
    final dateParts = date.split('-');
    final day = dateParts[2];
    final month = _getMonthAbbr(int.parse(dateParts[1]));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isCompleted ? AppColors.grey200 : mealColor.withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: (isCompleted ? AppColors.grey400 : mealColor)
                .withOpacity(0.08),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Left accent strip
            Container(
              width: 4.w,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.grey300 : mealColor,
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(14.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date block
                    Container(
                      width: 48.w,
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      decoration: BoxDecoration(
                        color: isCompleted ? AppColors.grey50 : mealBgColor,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            day,
                            style: AppTextStyle.titleLarge.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: isCompleted
                                  ? AppColors.grey400
                                  : mealColor,
                              height: 1.1,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            month,
                            style: AppTextStyle.caption.copyWith(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: isCompleted
                                  ? AppColors.grey400
                                  : mealColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top row: meal badge + status
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: mealBgColor,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getMealIcon(mealType),
                                      size: 12.sp,
                                      color: mealColor,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      mealType,
                                      style: AppTextStyle.caption.copyWith(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w600,
                                        color: mealColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 3.h,
                                ),
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? AppColors.successSoft
                                      : AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isCompleted
                                          ? Icons.check_circle_rounded
                                          : Icons.schedule_rounded,
                                      size: 10.sp,
                                      color: isCompleted
                                          ? AppColors.success
                                          : AppColors.primary,
                                    ),
                                    SizedBox(width: 3.w),
                                    Text(
                                      isCompleted ? 'Completed' : 'Scheduled',
                                      style: AppTextStyle.caption.copyWith(
                                        fontSize: 9.sp,
                                        fontWeight: FontWeight.w600,
                                        color: isCompleted
                                            ? AppColors.success
                                            : AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          // Menu name
                          Text(
                            menuName,
                            style: AppTextStyle.titleMedium.copyWith(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: isCompleted
                                  ? AppColors.textSecondary
                                  : AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6.h),
                          // Servings info
                          Row(
                            children: [
                              Icon(
                                Icons.people_outline_rounded,
                                size: 13.sp,
                                color: AppColors.grey400,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                '$quantity servings',
                                style: AppTextStyle.bodySmall.copyWith(
                                  fontSize: 11.sp,
                                  color: AppColors.grey500,
                                ),
                              ),
                            ],
                          ),
                          // Action buttons for upcoming
                          if (!isCompleted) ...[
                            SizedBox(height: 10.h),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildScheduleAction(
                                    icon: Icons.edit_outlined,
                                    label: 'Edit',
                                    color: AppColors.primary,
                                    bgColor: AppColors.primarySoft,
                                    onTap: () {
                                      Get.snackbar(
                                        'Edit',
                                        'Edit schedule functionality',
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: _buildScheduleAction(
                                    icon: Icons.close_rounded,
                                    label: 'Cancel',
                                    color: AppColors.error,
                                    bgColor: AppColors.errorSoft,
                                    onTap: () {
                                      _showCancelScheduleDialog(schedule);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduleAction({
    required IconData icon,
    required String label,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14.sp, color: color),
            SizedBox(width: 4.w),
            Text(
              label,
              style: AppTextStyle.labelMedium.copyWith(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthAbbr(int month) {
    const months = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC',
    ];
    return months[month - 1];
  }

  Widget _buildEmptyScheduleState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                color: AppColors.grey50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.calendar_today_rounded,
                size: 50.sp,
                color: AppColors.grey400,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'No Schedules Yet',
              style: AppTextStyle.titleMedium.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Start scheduling your meals to manage\nyour menu efficiently',
              style: AppTextStyle.bodySmall.copyWith(
                fontSize: 13.sp,
                color: AppColors.grey500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            CustomButton.filled(
              text: 'Create First Schedule',
              size: ButtonSize.medium,
              icon: Icons.add_rounded,
              onPressed: () => Get.toNamed(AppRoutes.SCHEDULE_MENU),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getMealIcon(String mealType) {
    switch (mealType.toLowerCase()) {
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

  Widget _buildFAB() {
    return Obx(
      () => FloatingActionButton.extended(
        onPressed: () {
          if (_currentTabIndex.value == 0) {
            Get.toNamed(AppRoutes.CREATE_MENU);
          } else {
            Get.toNamed(AppRoutes.SCHEDULE_MENU);
          }
        },
        backgroundColor: _currentTabIndex.value == 0
            ? AppColors.primary
            : AppColors.preparing,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        icon: Icon(Icons.add_rounded, size: 22.sp, color: AppColors.white),
        label: Text(
          _currentTabIndex.value == 0 ? 'Add Item' : 'New Schedule',
          style: AppTextStyle.labelLarge.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(int index) {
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
                  color: AppColors.errorSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 28.sp,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Delete Item?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'This item will be permanently removed from your menu.',
                style: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.grey500,
                  fontSize: 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        side: BorderSide(color: AppColors.grey200),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.grey600,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Deleted',
                          'Menu item removed successfully',
                          backgroundColor: AppColors.error,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 10.r,
                          duration: Duration(seconds: 2),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Delete',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.white,
                          fontSize: 14.sp,
                        ),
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

  void _showCancelScheduleDialog(Map<String, dynamic> schedule) {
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
                  color: AppColors.errorSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.cancel_outlined,
                  size: 28.sp,
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Cancel Schedule?',
                style: AppTextStyle.titleLarge.copyWith(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Are you sure you want to cancel "${schedule['menuName']}" scheduled for ${schedule['mealType']}?',
                style: AppTextStyle.bodyMedium.copyWith(
                  color: AppColors.grey500,
                  fontSize: 13.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        side: BorderSide(color: AppColors.grey200),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Keep',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.grey600,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Cancelled',
                          'Schedule cancelled successfully',
                          backgroundColor: AppColors.error,
                          colorText: AppColors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16.w),
                          borderRadius: 10.r,
                          duration: Duration(seconds: 2),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        'Cancel Schedule',
                        style: AppTextStyle.labelLarge.copyWith(
                          color: AppColors.white,
                          fontSize: 14.sp,
                        ),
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
}
