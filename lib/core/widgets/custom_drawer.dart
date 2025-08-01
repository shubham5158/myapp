import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/core/routes/route_name.dart';

class CustomDrawer extends StatelessWidget {
  final List<Map<String, dynamic>> users;

  const CustomDrawer({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300.w,
      elevation: 8,
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                itemCount: users.length,
                separatorBuilder: (context, index) {
                  return users[index]['name'] == 'Code of conduct'
                      ? Divider(
                        indent: 16.w,
                        endIndent: 16.w,
                        color: Colors.grey.shade200,
                      )
                      : const SizedBox.shrink();
                },
                itemBuilder:
                    (context, index) => _buildMenuItem(context, users[index]),
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    const String userName = 'Sameer';
    const String userEmail = 'sameer@example.com';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 25.h),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff00A9B7), Color(0xff0891A6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            userName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              fontFamily: 'DM Sans',
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            userEmail,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              fontFamily: 'DM Sans',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, Map<String, dynamic> user) {
    final String name = user['name'] ?? 'Unnamed';
    final bool isLogout = name == 'Logout';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        leading: _buildIcon(user['icon'], name, isLogout),
        title: Text(
          name,
          style: TextStyle(
            fontSize: 15.sp,
            color: isLogout ? Colors.red : const Color(0xff1F2937),
            fontWeight: FontWeight.w500,
            fontFamily: 'SF Pro Display',
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          size: 18.sp,
          color: Colors.grey.shade400,
        ),
        onTap: () {
          Navigator.pop(context);
          _handleUserTap(context, name);
        },
        hoverColor:
            isLogout
                ? Colors.red.withOpacity(0.05)
                : const Color(0xff00A9B7).withOpacity(0.05),
      ),
    );
  }

  Widget _buildIcon(String? asset, String name, bool isLogout) {
    final Color color = isLogout ? Colors.red : const Color(0xff00A9B7);
    final Color bgColor = color.withOpacity(0.1);

    return Container(
      width: 40.w,
      height: 40.w,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Center(
        child:
            asset != null
                ? SvgPicture.asset(
                  asset,
                  width: 20.w,
                  height: 20.w,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                )
                : Icon(_getDefaultIcon(name), size: 20.sp, color: color),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Center(
        child: Text(
          'School App v1.0.0',
          style: TextStyle(
            fontSize: 12.sp,
            color: Colors.grey.shade500,
            fontFamily: 'SF Pro Display',
          ),
        ),
      ),
    );
  }

  IconData _getDefaultIcon(String name) {
    switch (name) {
      case 'School Planner':
        return Icons.calendar_today_rounded;
      case 'My Class Timetable':
        return Icons.schedule_rounded;
      case 'LO and Lesson Plans':
        return Icons.book_rounded;
      case 'Exams and Evaluation':
        return Icons.quiz_rounded;
      case 'Select Language - English':
        return Icons.language_rounded;
      case 'Fees and Payment':
        return Icons.payment_rounded;
      case 'Pre Primary Evaluation':
        return Icons.child_care_rounded;
      case 'Online Assessment':
        return Icons.computer_rounded;
      case 'Gallery':
        return Icons.photo_library_rounded;
      case 'Code of conduct':
        return Icons.gavel_rounded;
      case 'Change Password':
        return Icons.lock_rounded;
      case 'Add Teacher':
        return Icons.person_add_rounded;
      case 'Privacy Policy':
        return Icons.privacy_tip_rounded;
      case 'Help':
        return Icons.help_rounded;
      case 'Contact Us':
        return Icons.contact_phone_rounded;
      case 'Logout':
        return Icons.logout_rounded;
      default:
        return Icons.menu_rounded;
    }
  }

  void _handleUserTap(BuildContext context, String userName) {
    if (userName == 'Logout') {
      _showLogoutDialog(context);
      return;
    }

    final routeMap = {
      'LO and Lesson Plans': '/lesson-plans',
      'Exams and Evaluation': '/exams',
      'Select Language - English': '_language',
      'Fees and Payment': '/fees',
      'Pre Primary Evaluation': '/pre-primary',
      'Code of conduct': '/code-conduct',
      'Change Password': '/change-password',
      'Privacy Policy': '/privacy',
      'Help': '/help',
      'Contact Us': '/contact',
    };

    final route = routeMap[userName];
    if (route == '_language') {
      _showLanguageSelector(context);
    } else if (route != null) {
      _navigateToPage(context, route);
    } else {
      _showComingSoonSnackBar(context, userName);
    }
  }

  void _navigateToPage(BuildContext context, String route) {
    // Replace with: Navigator.pushNamed(context, route);
    _showComingSoonSnackBar(
      context,
      route.replaceAll('/', '').replaceAll('-', ' '),
    );
  }

  void _showComingSoonSnackBar(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        backgroundColor: const Color(0xff00A9B7),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        margin: EdgeInsets.all(16.w),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: const Text('Logout'),
      content: const Text('Are you sure you want to logout?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text('Cancel', style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          onPressed: () async {
            // Close the dialog first
            Navigator.pop(dialogContext);

            // Perform logout
            await FirebaseAuth.instance.signOut();

            // Navigate to login and remove all previous routes
            Future.delayed(Duration.zero, () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                RouteName.login,
                (route) => false,
              );
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          child: const Text('Logout', style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}


  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder:
          (_) => Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Language',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20.h),
                ...['English', 'Hindi', 'Marathi'].map((lang) {
                  final isSelected = lang == 'English';
                  return ListTile(
                    leading: const Icon(Icons.language),
                    title: Text(lang),
                    trailing:
                        isSelected
                            ? const Icon(Icons.check, color: Color(0xff00A9B7))
                            : null,
                    onTap: () => Navigator.pop(context),
                  );
                }),
              ],
            ),
          ),
    );
  }
}
