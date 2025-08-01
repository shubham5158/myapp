import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeCard {
  final String title;
  final String subtitle;
  final Color color;
  final String iconPath;
  final Function onTap;

  const HomeCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconPath,
    required this.onTap,
  });

  Widget homeCard(BuildContext context) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        height: 120.h,
        width: 160.w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Title and Subtitle
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ],
              ),

              // Icon (SVG, aligned bottom right)
              Align(
                alignment: Alignment.bottomRight,
                child: SvgPicture.asset(
                  iconPath,
                  height: 32.h,
                  width: 32.w,
                  color: Colors.white.withOpacity(0.85),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
