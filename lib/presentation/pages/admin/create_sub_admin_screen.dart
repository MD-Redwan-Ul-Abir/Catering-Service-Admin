import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateSubAdminScreen extends StatelessWidget {
  const CreateSubAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Sub Admin', style: TextStyle(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile image upload
              GestureDetector(
                onTap: () {
                  Get.snackbar('Profile Picture', 'Select a profile picture');
                },
                child: Container(
                  width: 100.w,
                  height: 100.h,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(50.r),
                    border: Border.all(color: Colors.grey[400]!, width: 1),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 40.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              
              // Form fields
              TextField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              
              // Permissions section
              Text(
                'Permissions',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15.h),
              
              _PermissionItem(
                title: 'Create Menu',
                description: 'Allow creating new menu items',
              ),
              _PermissionItem(
                title: 'Edit Menu',
                description: 'Allow editing existing menu items',
              ),
              _PermissionItem(
                title: 'Delete Menu',
                description: 'Allow deleting menu items',
              ),
              _PermissionItem(
                title: 'Manage Orders',
                description: 'Allow updating order status',
              ),
              _PermissionItem(
                title: 'View Payments',
                description: 'Allow viewing payment information',
              ),
              _PermissionItem(
                title: 'Create Sub Admin',
                description: 'Allow creating other sub admins (Super Admin only)',
                disabled: true,
              ),
              _PermissionItem(
                title: 'Change Ownership',
                description: 'Allow transferring super admin rights (Super Admin only)',
                disabled: true,
              ),
              
              SizedBox(height: 30.h),
              
              ElevatedButton(
                onPressed: () {
                  Get.snackbar('Success', 'Sub admin created successfully');
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  'Create Sub Admin',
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

class _PermissionItem extends StatefulWidget {
  final String title;
  final String description;
  final bool disabled;

  const _PermissionItem({
    required this.title,
    required this.description,
    this.disabled = false,
  });

  @override
  _PermissionItemState createState() => _PermissionItemState();
}

class _PermissionItemState extends State<_PermissionItem> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Card(
        elevation: 1,
        child: CheckboxListTile(
          title: Text(
            widget.title,
            style: TextStyle(
              fontSize: 14.sp,
              color: widget.disabled ? Colors.grey : null,
            ),
          ),
          subtitle: Text(
            widget.description,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey[600],
            ),
          ),
          value: widget.disabled ? false : _isChecked,
          onChanged: widget.disabled ? null : (bool? value) {
            setState(() {
              _isChecked = value!;
            });
          },
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ),
    );
  }
}