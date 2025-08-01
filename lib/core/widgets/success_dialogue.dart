import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constant/image_constant.dart';


void showSuccessDialog(BuildContext context,String message) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Curved dialog
        ),
        child: Container(
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  ImageConstant.SUCCESS, // Replace with your asset image
                  height: 186.h,
                  width: 224.w,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Successful!!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF0C1630),
                  fontSize: 22.sp,
                  fontFamily: 'SF Pro Display',
                  fontWeight: FontWeight.w600,

                ),
              ),
              SizedBox(height: 10.h),

              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF6C7E8E),
                  fontSize: 14,
                  fontFamily: 'SF Pro Display',
                  fontWeight: FontWeight.w400,

                ),
              ),

              SizedBox(height: 10.h),

            ],
          ),
        ),
      );
    },
  );
}
