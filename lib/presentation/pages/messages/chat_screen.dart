import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_text_style.dart';
import '../../widgets/custom_app_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  // Mock customer data
  static const _customers = [
    _Customer(name: 'Sarah Johnson', initials: 'SJ', color: AppColors.primary),
    _Customer(name: 'Mike Chen', initials: 'MC', color: AppColors.accent),
    _Customer(name: 'Emily Davis', initials: 'ED', color: AppColors.secondary),
    _Customer(name: 'Alex Rivera', initials: 'AR', color: AppColors.preparing),
    _Customer(name: 'Lisa Thompson', initials: 'LT', color: AppColors.info),
    _Customer(name: 'David Wilson', initials: 'DW', color: AppColors.error),
    _Customer(name: 'Anna Brown', initials: 'AB', color: AppColors.primaryDark),
  ];

  // Mock messages (newest first)
  static const _messages = [
    _Message(
      text: 'Perfect, I\'ll confirm the order for 50 guests',
      time: '2:30 PM',
      isMe: false,
      dateLabel: null,
    ),
    _Message(
      text:
          'Yes, we can accommodate that. The menu includes appetizers, main course, and desserts for AED 75 per person.',
      time: '2:28 PM',
      isMe: true,
      dateLabel: null,
    ),
    _Message(
      text: 'Can you handle a corporate event for 50 people next Friday?',
      time: '2:25 PM',
      isMe: false,
      dateLabel: 'Today',
    ),
    _Message(
      text: 'You\'re welcome! Let us know if you need anything else.',
      time: '6:15 PM',
      isMe: true,
      dateLabel: null,
    ),
    _Message(
      text: 'Thank you so much! The food was amazing at the event yesterday.',
      time: '6:10 PM',
      isMe: false,
      dateLabel: null,
    ),
    _Message(
      text:
          'Your order has been confirmed. Delivery is scheduled for 11:30 AM.',
      time: '10:00 AM',
      isMe: true,
      dateLabel: 'Yesterday',
    ),
    _Message(
      text:
          'I\'d like to place an order for the Premium Lunch Package for 25 guests.',
      time: '9:45 AM',
      isMe: false,
      dateLabel: null,
    ),
    _Message(
      text: 'Hi! Welcome to our catering service. How can I help you today?',
      time: '9:40 AM',
      isMe: true,
      dateLabel: null,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customerId = (Get.arguments ?? 0) as int;
    final customer = customerId < _customers.length
        ? _customers[customerId]
        : _customers[0];

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: CustomAppBar(
        title: customer.name,
        subtitle: 'Online',
        showBackButton: true,
      ),
      body: Column(
        children: [
          Expanded(child: _buildMessagesList()),
          _buildMessageInput(customer),
        ],
      ),
    );
  }

  Widget _buildMessagesList() {
    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        // Date label comes after the message (since list is reversed)
        final showDateLabel = message.dateLabel != null;

        return Column(
          children: [
            if (showDateLabel) _buildDateSeparator(message.dateLabel!),
            _buildMessageBubble(message),
          ],
        );
      },
    );
  }

  Widget _buildDateSeparator(String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.grey200, width: 1),
          ),
          child: Text(
            label,
            style: AppTextStyle.caption.copyWith(
              color: AppColors.grey500,
              fontSize: 11.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(_Message message) {
    final isMe = message.isMe;

    return Padding(
      padding: EdgeInsets.only(
        top: 4.h,
        bottom: 4.h,
        left: isMe ? 48.w : 0,
        right: isMe ? 0 : 48.w,
      ),
      child: Align(
        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: isMe ? AppColors.primary : AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
              bottomLeft: Radius.circular(isMe ? 16.r : 4.r),
              bottomRight: Radius.circular(isMe ? 4.r : 16.r),
            ),
            border: isMe
                ? null
                : Border.all(color: AppColors.grey200, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message.text,
                style: AppTextStyle.bodySmall.copyWith(
                  color: isMe ? AppColors.white : AppColors.textPrimary,
                  fontSize: 13.5.sp,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message.time,
                    style: AppTextStyle.caption.copyWith(
                      color: isMe
                          ? AppColors.white.withValues(alpha: 0.7)
                          : AppColors.grey400,
                      fontSize: 10.sp,
                    ),
                  ),
                  if (isMe) ...[
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.done_all_rounded,
                      size: 13.sp,
                      color: AppColors.white.withValues(alpha: 0.7),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput(_Customer customer) {
    return Container(
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey100, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Attachment button
            GestureDetector(
              onTap: () {
                Get.snackbar(
                  'Attach',
                  'Select a file to attach',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.add_rounded,
                  size: 22.sp,
                  color: AppColors.grey600,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            // Text field
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: TextField(
                  controller: _messageController,
                  style: AppTextStyle.bodySmall.copyWith(
                    fontSize: 13.sp,
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: AppTextStyle.bodySmall.copyWith(
                      color: AppColors.grey400,
                      fontSize: 13.sp,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                  ),
                  textCapitalization: TextCapitalization.sentences,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            // Send button
            GestureDetector(
              onTap: () {
                if (_messageController.text.trim().isNotEmpty) {
                  _messageController.clear();
                }
              },
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.send_rounded,
                  size: 18.sp,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Customer {
  final String name;
  final String initials;
  final Color color;

  const _Customer({
    required this.name,
    required this.initials,
    required this.color,
  });
}

class _Message {
  final String text;
  final String time;
  final bool isMe;
  final String? dateLabel;

  const _Message({
    required this.text,
    required this.time,
    required this.isMe,
    required this.dateLabel,
  });
}
