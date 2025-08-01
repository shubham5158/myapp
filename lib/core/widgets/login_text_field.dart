import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/services.dart';

import '../utils/colors.dart';

class Login_Text_Field extends StatefulWidget {
  final TextEditingController? controller;
  final bool obsecureText;
  final String? prefixIcon;
  final String? suffixIcon;
  final String? hinttext;
  final String? lableText;
  final VoidCallback? onSuffixTap;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool isEnabled;
  final bool shouldSanitize;
  final int? maxLines;
  final bool autoFocus;
  final int? maxLength;
  final bool isEmail;
  final Widget? customPrefixWidget; // NEW

  const Login_Text_Field({
    super.key,
    this.obsecureText = false,
    this.controller,
    required this.prefixIcon,
    this.suffixIcon,
    this.hinttext,
    this.lableText,
    this.onSuffixTap,
    this.validator,
    this.keyboardType,
    this.inputFormatters,
    this.isEnabled = true,
    this.maxLines = 1,
    this.autoFocus = false,
    this.maxLength,
    this.shouldSanitize = false,
    this.isEmail = false,
    this.customPrefixWidget, // NEW
  });

  @override
  _Login_Text_FieldState createState() => _Login_Text_FieldState();
}

class _Login_Text_FieldState extends State<Login_Text_Field> {
  Color borderColor = AppColors.slate_gray;
  Color prfix_iconColor = AppColors.primary_color;
  Color suffix_iconColor = AppColors.slate_gray;
  Color fillColor = AppColors.white;
  String? errorText;

  @override
  Widget build(BuildContext context) {
    Color disabledIconColor = AppColors.philippine_silver;

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          obscureText: widget.obsecureText,
          style: TextStyle(color: AppColors.eerie_black),
          validator: (value) {
            final error = _validateInput(value);
            setState(() {
              if (error == null) {
                borderColor = AppColors.slate_gray;
                prfix_iconColor = AppColors.primary_color;
                suffix_iconColor = AppColors.slate_gray;
                fillColor = AppColors.white;
                errorText = null;
              } else {
                borderColor = AppColors.carmine_pink;
                prfix_iconColor = AppColors.carmine_pink;
                suffix_iconColor = AppColors.carmine_pink;
                fillColor = AppColors.misty_rose;
                errorText = error;
              }
            });
            return error;
          },
          onChanged: (text) {
            if (widget.shouldSanitize) {
              String sanitizedInput = text.replaceAll(" ", '');
              widget.controller?.text = sanitizedInput;
              widget.controller?.selection =
                  TextSelection.collapsed(offset: sanitizedInput.length);
            }
          },
          keyboardType: widget.keyboardType ?? TextInputType.text,
          inputFormatters: widget.inputFormatters,
          enabled: widget.isEnabled,
          autofocus: widget.autoFocus,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          decoration: InputDecoration(
            labelText: widget.lableText,
            labelStyle: TextStyle(
              color: AppColors.slate_gray,
              fontSize: 14.sp,
              fontFamily: 'SF Pro Display',
              fontWeight: FontWeight.w400,
              letterSpacing: 0.20,
            ),
            prefixIcon: widget.customPrefixWidget ??
                (widget.prefixIcon != null
                    ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        child: _getIcon(
                          widget.prefixIcon,
                          widget.isEnabled ? prfix_iconColor : disabledIconColor,
                        ),
                      )
                    : null),
            suffixIcon: widget.suffixIcon != null
                ? GestureDetector(
                    onTap: widget.onSuffixTap,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                      child: _getIcon(
                        widget.suffixIcon,
                        widget.isEnabled ? suffix_iconColor : disabledIconColor,
                      ),
                    ),
                  )
                : null,
            hintText: widget.hinttext,
            hintStyle: TextStyle(
              color: AppColors.slate_gray,
              fontSize: 14.sp,
              fontFamily: 'SF Pro Display',
              fontWeight: FontWeight.w400,
              height: 0.11.h,
              letterSpacing: 0.20,
            ),
            filled: true,
            fillColor: widget.isEnabled ? fillColor : AppColors.cultured,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: widget.isEnabled
                  ? BorderSide(color: borderColor)
                  : BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.isEnabled ? AppColors.slate_gray : Colors.transparent,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: widget.isEnabled ? AppColors.slate_gray : Colors.transparent,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            errorStyle: TextStyle(
              color: AppColors.carmine_pink,
              fontSize: 12.sp,
              fontFamily: 'SF Pro Display',
              fontWeight: FontWeight.w400,
              letterSpacing: 0.20,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return '${widget.lableText ?? "Field"} is required';
    }
    if (widget.isEmail) {
      final emailRegex = RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
      if (!emailRegex.hasMatch(value)) {
        return 'Please enter a valid email';
      }
    }
    return widget.validator?.call(value);
  }

  Widget _getIcon(String? iconPath, Color iconColor) {
    if (iconPath == null) return Container();
    return SvgPicture.asset(
      iconPath,
      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
    );
  }
}
