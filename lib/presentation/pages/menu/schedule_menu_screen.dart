import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class ScheduleMenuScreen extends StatelessWidget {
  const ScheduleMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Schedule Menu',
        showBackButton: true,
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Calendar
            TableCalendar(
              focusedDay: DateTime.now(),
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              calendarFormat: CalendarFormat.month,
              onDaySelected: (selectedDay, focusedDay) {
                // Handle day selection
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.blue[300],
                  shape: BoxShape.circle,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            
            // Selected date display
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Selected Date: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CustomButton.outline(
                    text: 'Change',
                    size: ButtonSize.small,
                    fullWidth: false,
                    onPressed: () {
                      // Open date picker
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            
            // Meal type selection
            Text(
              'Select Meal Type',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _MealTypeButton(
                    title: 'Breakfast',
                    isSelected: true,
                    onTap: () {},
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _MealTypeButton(
                    title: 'Lunch',
                    isSelected: false,
                    onTap: () {},
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: _MealTypeButton(
                    title: 'Dinner',
                    isSelected: false,
                    onTap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            
            // Available menus
            Text(
              'Available Menus',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),
            
            Expanded(
              child: ListView.separated(
                itemCount: 6,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: CheckboxListTile(
                      title: Text('Menu Item ${index + 1}'),
                      subtitle: Text('\$${(index + 1) * 15}.00'),
                      value: false,
                      onChanged: (bool? value) {
                        // Handle selection
                      },
                    ),
                  );
                },
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Quantity input
            CustomTextField(
              label: 'Available Quantity',
              type: TextFieldType.number,
              controller: TextEditingController(text: '50'),
            ),
            SizedBox(height: 20.h),
            
            // Action button
            CustomButton.filled(
              text: 'Schedule Menu',
              onPressed: () {
                Get.snackbar('Scheduled', 'Menu scheduled successfully');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MealTypeButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _MealTypeButton({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[200],
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}