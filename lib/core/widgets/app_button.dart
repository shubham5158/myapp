import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/colors.dart';


class AppButton extends StatelessWidget {
   String text;
   Function onPressed;
   Color ?color;
   Color ?textColor;
   double borderRadius;
   double fontSize;
   double height;
   double width;
   EdgeInsetsGeometry? padding;
   bool isEnabled;


   AppButton({
     super.key,
     required this.text,
     required this.onPressed,
     Color ? color,
     Color ? textColor,
     double? borderRadius,
     double? fontSize,
     double? height,
     double? width,
     EdgeInsets? padding,
     this.isEnabled = true,
   })  : borderRadius = borderRadius ?? 12.r,
         fontSize = fontSize ?? 16.sp,
         height = height ?? 58.h,
         width = width ?? 327.w,
         color = color ?? AppColors.primary_color,
         textColor = textColor ?? AppColors.white,
         padding = padding ?? EdgeInsets.symmetric(horizontal: 40.w, vertical: 19.h);

  @override
  Widget build(BuildContext context) {


    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor:  color, // Set the background color
        disabledBackgroundColor: color?.withOpacity(0.20),
        padding: padding, // Set padding
        fixedSize: Size(width, height), // Set fixed size
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius), // Rounded corners
        ),
      ),
      onPressed:
        isEnabled ? () => onPressed() : null,

      child: Text(
        text,
        style: TextStyle(
          color: isEnabled ? textColor : textColor?.withOpacity(0.5) , // Set text color
          fontSize: fontSize,
          fontFamily: 'SF Pro Display',
          fontWeight: FontWeight.w700,
          height: 0.2

        ),
      ),
    );
  }
}