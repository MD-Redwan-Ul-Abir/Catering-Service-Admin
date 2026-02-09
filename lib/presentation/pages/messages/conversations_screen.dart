import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';

class ConversationsScreen extends StatefulWidget {
  const ConversationsScreen({super.key});

  @override
  State<ConversationsScreen> createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen> {
  int _selectedFilter = 0;
  final _searchController = TextEditingController();

  final _conversations = const [
    _Conversation(
      name: 'Sarah Johnson',
      initials: 'SJ',
      lastMessage: 'Perfect, I\'ll confirm the order for 50 guests',
      time: '2:30 PM',
      unreadCount: 3,
      isOnline: true,
      avatarColor: AppColors.primary,
    ),
    _Conversation(
      name: 'Mike Chen',
      initials: 'MC',
      lastMessage: 'Can you add gluten-free options to the menu?',
      time: '1:15 PM',
      unreadCount: 1,
      isOnline: true,
      avatarColor: AppColors.accent,
    ),
    _Conversation(
      name: 'Emily Davis',
      initials: 'ED',
      lastMessage: 'Thank you! The food was amazing at the event',
      time: '12:40 PM',
      unreadCount: 0,
      isOnline: false,
      avatarColor: AppColors.secondary,
    ),
    _Conversation(
      name: 'Alex Rivera',
      initials: 'AR',
      lastMessage: 'What time will the delivery arrive tomorrow?',
      time: '11:20 AM',
      unreadCount: 0,
      isOnline: false,
      avatarColor: AppColors.preparing,
    ),
    _Conversation(
      name: 'Lisa Thompson',
      initials: 'LT',
      lastMessage: 'I need to update the guest count to 75',
      time: 'Yesterday',
      unreadCount: 2,
      isOnline: true,
      avatarColor: AppColors.info,
    ),
    _Conversation(
      name: 'David Wilson',
      initials: 'DW',
      lastMessage: 'Is the wedding package still available for June?',
      time: 'Yesterday',
      unreadCount: 0,
      isOnline: false,
      avatarColor: AppColors.error,
    ),
    _Conversation(
      name: 'Anna Brown',
      initials: 'AB',
      lastMessage: 'Got it, I\'ll send the deposit today',
      time: 'Mon',
      unreadCount: 0,
      isOnline: false,
      avatarColor: AppColors.primaryDark,
    ),
  ];

  List<_Conversation> get _filteredConversations {
    if (_selectedFilter == 1) {
      return _conversations.where((c) => c.unreadCount > 0).toList();
    }
    return _conversations;
  }

  int get _totalUnread =>
      _conversations.fold(0, (sum, c) => sum + c.unreadCount);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSecondary,
      appBar: CustomAppBar(
        title: 'Messages',
        actions: [
          AppBarIconButton(
            icon: Icons.edit_square,
            onTap: () {
              Get.snackbar('New Message', 'Start a new conversation',
                  snackPosition: SnackPosition.BOTTOM);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 12.h),
          _buildSearch(),
          SizedBox(height: 12.h),
          _buildFilterTabs(),
          SizedBox(height: 8.h),
          _buildConversationsList(),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: CustomTextField(
        type: TextFieldType.search,
        controller: _searchController,
        hintText: 'Search conversations...',
      ),
    );
  }

  Widget _buildFilterTabs() {
    final filters = ['All', 'Unread ($_totalUnread)'];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: List.generate(filters.length, (index) {
          final isSelected = _selectedFilter == index;
          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.grey200,
                    width: 1,
                  ),
                ),
                child: Text(
                  filters[index],
                  style: AppTextStyle.labelMedium.copyWith(
                    color: isSelected ? AppColors.white : AppColors.grey600,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildConversationsList() {
    final conversations = _filteredConversations;
    return Expanded(
      child: conversations.isEmpty
          ? _buildEmptyState()
          : Container(
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: AppColors.grey100, width: 1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: conversations.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 1,
                    color: AppColors.grey100,
                    indent: 76.w,
                  ),
                  itemBuilder: (context, index) {
                    return _buildConversationTile(conversations[index], index);
                  },
                ),
              ),
            ),
    );
  }

  Widget _buildConversationTile(_Conversation conversation, int index) {
    final hasUnread = conversation.unreadCount > 0;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Get.toNamed(AppRoutes.CHAT, arguments: index),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              // Avatar with online indicator
              Stack(
                children: [
                  Container(
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: conversation.avatarColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        conversation.initials,
                        style: AppTextStyle.titleSmall.copyWith(
                          color: conversation.avatarColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                  ),
                  if (conversation.isOnline)
                    Positioned(
                      right: 1.w,
                      bottom: 1.h,
                      child: Container(
                        width: 13.w,
                        height: 13.w,
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.white, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(width: 12.w),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + time row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            conversation.name,
                            style: AppTextStyle.titleSmall.copyWith(
                              fontWeight:
                                  hasUnread ? FontWeight.w700 : FontWeight.w600,
                              fontSize: 14.sp,
                              color: AppColors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          conversation.time,
                          style: AppTextStyle.caption.copyWith(
                            color: hasUnread
                                ? AppColors.primary
                                : AppColors.grey400,
                            fontSize: 11.sp,
                            fontWeight:
                                hasUnread ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    // Message + badge row
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            conversation.lastMessage,
                            style: AppTextStyle.bodySmall.copyWith(
                              color: hasUnread
                                  ? AppColors.grey700
                                  : AppColors.grey500,
                              fontSize: 12.sp,
                              fontWeight:
                                  hasUnread ? FontWeight.w500 : FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (hasUnread) ...[
                          SizedBox(width: 8.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 7.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              '${conversation.unreadCount}',
                              style: AppTextStyle.labelSmall.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 10.sp,
                              ),
                            ),
                          ),
                        ],
                      ],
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 48.sp,
            color: AppColors.grey300,
          ),
          SizedBox(height: 12.h),
          Text(
            'No conversations',
            style: AppTextStyle.titleSmall.copyWith(
              color: AppColors.grey500,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Your messages will appear here',
            style: AppTextStyle.bodySmall.copyWith(
              color: AppColors.grey400,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class _Conversation {
  final String name;
  final String initials;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final Color avatarColor;

  const _Conversation({
    required this.name,
    required this.initials,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isOnline,
    required this.avatarColor,
  });
}
