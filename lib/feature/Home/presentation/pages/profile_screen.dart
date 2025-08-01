import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/utils/colors.dart';
import 'package:myapp/core/widgets/base_widgets.dart';

import '../../../../core/routes/route_name.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<Map<String, dynamic>> profileOptions = [
    {
      'icon': Icons.payment_rounded,
      'title': 'Fees and Payment',
      'subtitle': 'Manage your payments',
      'color': Color(0xFF4CAF50),
    },
    {
      'icon': Icons.book_rounded,
      'title': 'Lessons and Plans',
      'subtitle': 'Your learning journey',
      'color': Color(0xFF2196F3),
    },
    {
      'icon': Icons.school_rounded,
      'title': 'Pre Primary Evaluation',
      'subtitle': 'Track your progress',
      'color': Color(0xFFFF9800),
    },
    {
      'icon': Icons.language_rounded,
      'title': 'Select Language',
      'subtitle': 'Choose your preference',
      'color': Color(0xFF9C27B0),
    },
    {
      'icon': Icons.lock_rounded,
      'title': 'Change Password',
      'subtitle': 'Update your security',
      'color': Color(0xFFFF5722),
    },
    {
      'icon': Icons.privacy_tip_rounded,
      'title': 'Privacy Policy',
      'subtitle': 'Your data protection',
      'color': Color(0xFF607D8B),
    },
    {
      'icon': Icons.help_rounded,
      'title': 'Help',
      'subtitle': 'Get support',
      'color': Color(0xFF795548),
    },
    {
      'icon': Icons.info_rounded,
      'title': 'About Us',
      'subtitle': 'Learn more about us',
      'color': Color(0xFF3F51B5),
    },
    {
      'icon': Icons.logout_rounded,
      'title': 'Logout',
      'subtitle': 'Sign out of your account',
      'color': Color(0xFFF44336),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Profile",
      true,
      false,
      _buildBody(context),
      context,
    ).baseScaffold();
  }

  Widget _buildBody(BuildContext context) {
    return SafeArea(
      child: ListView.separated(
        padding: EdgeInsets.all(20.w),
        itemCount:
            profileOptions.length + 2, // +1 for header, +1 for final divider
        separatorBuilder: (context, index) {
          // Skip divider after header (index 0) and before final line
          if (index == 0 || index == profileOptions.length)
            return SizedBox(height: 20.h);

          return Divider(
            height: 1.h,
            indent: 70.w,
            endIndent: 20.w,
            color: Colors.grey[200],
          );
        },
        itemBuilder: (context, index) {
          if (index == 0) return _buildProfileHeader();
          if (index == profileOptions.length + 1) {
            // Final bottom divider
            return Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: Divider(
                height: 1.h,
                thickness: 1.h,
                indent: 8.w,
                endIndent: 8.w,
                color: Colors.grey[300],
              ),
            );
          }

          final item = profileOptions[index - 1];
          return _buildListTile(context, item);
        },
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Row(
            children: [
              CircleAvatar(
                radius: 35.r,
                child: SvgPicture.asset(
                  ImageConstant.GOOGLE,
                  width: 50.w,
                  height: 50.h,
                ),
              ),
              SizedBox(width: 20.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shubham Gogawale',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      'shubham@example.com',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        Divider(height: 1.h, thickness: 1.h, color: AppColors.slate_gray),
      ],
    );
  }

  Widget _buildListTile(BuildContext context, Map<String, dynamic> item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () => _onOptionTap(context, item['title']),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
          child: Row(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: item['color'].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(item['icon'], color: item['color'], size: 24.sp),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'],
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    if (item['subtitle'] != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        item['subtitle'],
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16.sp,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onOptionTap(BuildContext context, String title) {
    HapticFeedback.lightImpact();

    switch (title) {
      case 'Fees and Payment':
        // Navigator.pushNamed(context, RouteName.fees);
        break;
      case 'Lessons and Plans':
        // Navigator.pushNamed(context, RouteName.lessons);
        break;
      case 'Logout':
        _handleLogout(context);
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$title tapped'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        );
        break;
    }
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (BuildContext context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon container
                  Container(
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3F3),
                      borderRadius: BorderRadius.circular(40.r),
                      border: Border.all(
                        color: const Color(0xFFFFE6E6),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.logout_rounded,
                      size: 40.sp,
                      color: const Color(0xFFE53E3E),
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Title
                  Text(
                    'Logout Confirmation',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A202C),
                      letterSpacing: -0.5,
                    ),
                  ),

                  SizedBox(height: 12.h),

                  // Message
                  Text(
                    'Are you sure you want to logout?\nYou\'ll need to sign in again to access your account.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF718096),
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // Buttons
                  Row(
                    children: [
                      // Cancel Button
                      Expanded(
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF4A5568),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w),

                      // Logout Button
                      Expanded(
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE53E3E), Color(0xFFDD3A3A)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFE53E3E).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              // Add your logout logic here
                              _performLogout(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.white,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            child: Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                              ),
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

  // Helper method to handle the actual logout process
  void _performLogout(BuildContext context) async {
    try {
      // 1. Sign out from Firebase
      await FirebaseAuth.instance.signOut();

      // 2. Optionally, clear any local storage (like SharedPreferences) if used

      // 3. Navigate to the login screen and clear navigation stack
      Navigator.pushNamedAndRemoveUntil(
        context,
        RouteName.login, // replace with your login route
        (Route<dynamic> route) => false,
      );

      // 4. Show a success message (optional)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
              SizedBox(width: 12),
              const Text('Successfully logged out'),
            ],
          ),
          backgroundColor: const Color(0xFF38A169),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
    } catch (e) {
      // Handle errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
