import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constant/image_constant.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/widgets/base_widgets.dart';
import '../../../../core/widgets/login_text_field.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Forgot Password",
      true,
      false,
      buildBody(),
      context,
    ).baseScaffold();
  }

  Widget buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 153.h),
              _buildHeader(),
              SizedBox(height: 40.h),
              _buildPasswordField(),
              SizedBox(height: 20.h),
              _buildConfirmPasswordField(),
              SizedBox(height: 40.h),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          Text(
            "Create New Password",
            style: TextStyle(
              color: AppColors.eerie_black,
              fontSize: 24.sp,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              height: 1.25.h,
              letterSpacing: 0.50,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            "Enter and confirm your new password",
            style: TextStyle(
              color: AppColors.slate_gray,
              fontSize: 14.sp,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.LOCK,
      hinttext: "Enter your password",
      controller: passwordController,
      obsecureText: !isPasswordVisible,
      shouldSanitize: true,
      keyboardType: TextInputType.visiblePassword,
      suffixIcon: isPasswordVisible
          ? ImageConstant.VISIBILITY
          : ImageConstant.VISIBILITY_OFF,
      onSuffixTap: () {
        setState(() {
          isPasswordVisible = !isPasswordVisible;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Password is required";
        }
        if (value.length < 6) {
          return "Password must be at least 6 characters";
        }
        return null;
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.LOCK,
      hinttext: "Confirm your password",
      controller: confirmPasswordController,
      obsecureText: !isConfirmPasswordVisible,
      shouldSanitize: true,
      keyboardType: TextInputType.visiblePassword,
      suffixIcon: isConfirmPasswordVisible
          ? ImageConstant.VISIBILITY
          : ImageConstant.VISIBILITY_OFF,
      onSuffixTap: () {
        setState(() {
          isConfirmPasswordVisible = !isConfirmPasswordVisible;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Confirm Password is required";
        }
        if (value != passwordController.text) {
          return "Passwords do not match";
        }
        return null;
      },
    );
  }

  Widget _buildSubmitButton() {
  return SizedBox(
    width: double.infinity,
    height: 56.h,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary_color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      onPressed: () {
        if (_formKey.currentState?.validate() ?? false) {
          // Optionally show a success message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password changed successfully")),
          );
         
            Navigator.pushReplacementNamed(context, '/login');
        }
      },
      child: Text(
        "Confirm",
        style: TextStyle(
          color: Colors.white,
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

}
