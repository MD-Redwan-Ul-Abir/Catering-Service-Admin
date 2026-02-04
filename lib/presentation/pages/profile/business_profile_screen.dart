import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class BusinessProfileScreen extends StatelessWidget {
  const BusinessProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Business Profile', style: TextStyle(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Business logo
              GestureDetector(
                onTap: () {
                  Get.snackbar('Change Logo', 'Select a new business logo');
                },
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 120.w,
                      height: 120.h,
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: AssetImage('assets/images/placeholder.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Icon(
                        Icons.business,
                        size: 60.sp,
                        color: Colors.blue[300],
                      ),
                    ),
                    Container(
                      width: 35.w,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18.sp,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              
              // Business info
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    children: [
                      _BusinessField(
                        label: 'Business Name',
                        value: 'Delicious Catering Services',
                        icon: Icons.store,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Business Email',
                        value: 'info@deliciouscatering.com',
                        icon: Icons.email,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Business Phone',
                        value: '+1 234 567 8900',
                        icon: Icons.phone,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Business Address',
                        value: '456 Business Avenue, City, Country',
                        icon: Icons.location_on,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Established Year',
                        value: '2015',
                        icon: Icons.calendar_today,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Opening Time',
                        value: '08:00 AM',
                        icon: Icons.access_time,
                      ),
                      Divider(height: 20.h),
                      _BusinessField(
                        label: 'Closing Time',
                        value: '10:00 PM',
                        icon: Icons.access_time,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Bank details
              ExpansionTile(
                title: Text(
                  'Bank Details',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                children: [
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        children: [
                          _BusinessField(
                            label: 'Bank Name',
                            value: 'Example Bank',
                            icon: Icons.account_balance,
                          ),
                          Divider(height: 20.h),
                          _BusinessField(
                            label: 'Account Number',
                            value: '1234567890',
                            icon: Icons.credit_card,
                          ),
                          Divider(height: 20.h),
                          _BusinessField(
                            label: 'Account Name',
                            value: 'Delicious Catering Services',
                            icon: Icons.person,
                          ),
                          Divider(height: 20.h),
                          _BusinessField(
                            label: 'Branch Name',
                            value: 'Main Branch',
                            icon: Icons.location_city,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              
              // Social media
              ExpansionTile(
                title: Text(
                  'Social Media',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                children: [
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        children: [
                          _BusinessField(
                            label: 'Facebook',
                            value: 'facebook.com/deliciouscatering',
                            icon: Icons.facebook,
                          ),
                          Divider(height: 20.h),
                          _BusinessField(
                            label: 'Instagram',
                            value: '@deliciouscatering',
                            icon: Icons.camera_alt,
                          ),
                          Divider(height: 20.h),
                          _BusinessField(
                            label: 'Website',
                            value: 'www.deliciouscatering.com',
                            icon: Icons.web,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              
              // Action button
              ElevatedButton(
                onPressed: () {
                  Get.snackbar('Edit Business Profile', 'Edit business profile functionality');
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  'Edit Business Profile',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BusinessField extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _BusinessField({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[600], size: 20.sp),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
        ],
      ),
    );
  }
}