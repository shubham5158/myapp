import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/utils/colors.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/base_widgets.dart';
import '../../../../core/widgets/login_text_field.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>(); // ✅ Added form key
  String selectedCountryCode = "+91";
  final TextEditingController userIDController = TextEditingController();

  @override
  void dispose() {
    userIDController.dispose();
    super.dispose();
  }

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
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 66.h),
              _buildHeader(),
              SizedBox(height: 32.h),
              buildLogo(),
              SizedBox(height: 32.h),
              _buildTextFieldSection("Email ID", _buildEmailField()),
              SizedBox(height: 56.h),
              _buildLoginButton(),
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
            "Recover your password",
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
            "We will send a password to registered Mobile number",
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

  Widget buildLogo() {
    return Center(
      child: SvgPicture.asset(
        ImageConstant.ForgotPassword,
        width: 130.w,
        height: 130.h,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildTextFieldSection(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 8.h),
          child: Text(
            label,
            style: TextStyle(
              color: AppColors.eerie_black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'SF Pro Display',
            ),
          ),
        ),
        field,
      ],
    );
  }

  Widget _buildEmailField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.EMAIL,
      hinttext: "Enter your Email ID",
      controller: userIDController,
      shouldSanitize: true,
      keyboardType: TextInputType.text,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Email is required";
        }
        if (!RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(value)) {
          return "Enter a valid email";
        }
        return null;
      },
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: AppButton(
        text: "Send OTP",
        onPressed: () {
          if (_formKey.currentState?.validate() ?? false) {
            Navigator.pushNamed(context, RouteName.otp_verify);
          }
        },
      ),
    );
  }
}
