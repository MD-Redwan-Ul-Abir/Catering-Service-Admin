import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChangeOwnershipScreen extends StatelessWidget {
  const ChangeOwnershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Change Ownership', style: TextStyle(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Warning card
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(color: Colors.orange),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange),
                      SizedBox(width: 10.w),
                      Text(
                        'Important Notice',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Transferring ownership will remove your super admin privileges and assign them to another admin. You will become a regular admin after the transfer.',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.orange[800],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            
            // Current owner info
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Owner',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Container(
                          width: 50.w,
                          height: 50.h,
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          child: Icon(
                            Icons.person,
                            color: Colors.blue,
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Super Admin',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'admin@example.com',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            
            // Select new owner
            Text(
              'Select New Owner',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10.h),
            
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    child: RadioListTile<int>(
                      title: Text('Sub Admin ${index + 1}'),
                      subtitle: Text('admin${index + 1}@example.com'),
                      value: index,
                      groupValue: -1, // None selected initially
                      onChanged: (int? value) {
                        // Handle selection
                      },
                    ),
                  );
                },
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Transfer button
            ElevatedButton(
              onPressed: () {
                _showTransferConfirmationDialog();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                'Transfer Ownership',
                style: TextStyle(fontSize: 16.sp, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTransferConfirmationDialog() {
    Get.defaultDialog(
      title: "Confirm Ownership Transfer",
      middleText: "Are you sure you want to transfer super admin rights? You will lose all super admin privileges.",
      textConfirm: "Transfer",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onCancel: () {
        Get.back();
      },
      onConfirm: () {
        Get.snackbar('Ownership Transferred', 'Super admin rights transferred successfully');
        Get.back();
      },
    );
  }
}