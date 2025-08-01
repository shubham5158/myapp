import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constant/image_constant.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final bool showActionButton;
  final VoidCallback? onBackPressed;
  final Function? onActionPressed;
  final Widget? extraWidget;

  const CustomAppBar({super.key, 
    required this.title,
    this.showBackButton = true,
    this.showActionButton = false,
    this.onBackPressed,
    this.onActionPressed,
    this.extraWidget,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: showBackButton
          ? Row(
              children: [
                SizedBox(width: 13.w),
                InkWell(
                  onTap: onBackPressed ?? () => Navigator.pop(context),
                  child: Container(
                    width: 32.w,
                    height: 34.h,
                    decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(width: 1.w, color: const Color(0xFFEAF0F5)),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        ImageConstant.BACK_ARROW,
                        width: 7.0.w,
                        height: 12.0.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : null,
      title: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
              fontFamily: 'SF Pro Display',
            ),
          ),
          SizedBox(width: 8.0.w),
          if (extraWidget != null) extraWidget!,
          // Display extra widget if provided
        ],
      ),
      actions: [
        if (showActionButton)
          InkWell(
            onTap: () {
              onActionPressed!();
            },
            child: Container(
              width: 40.w,
              height: 40.h,
              margin: const EdgeInsets.only(right: 16),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                shadows: [
                  BoxShadow(
                    color: const Color(0x0F000000),
                    blurRadius: 24.r,
                    offset: const Offset(0, 4),
                    spreadRadius: 0,
                  )
                ],
              ),
              child: SvgPicture.asset(
                ImageConstant.ATTACHMENT,
                height: 20.h,
                width: 20.w,
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
