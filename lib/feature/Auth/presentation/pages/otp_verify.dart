import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/utils/colors.dart';
import 'package:myapp/feature/Auth/presentation/pages/change_password.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/base_widgets.dart';
import '../../../../core/widgets/success_dialogue.dart';

class OtpVerify extends StatefulWidget {
  const OtpVerify({super.key});

  @override
  State<OtpVerify> createState() => _OtpVerifyState();
}

class _OtpVerifyState extends State<OtpVerify> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<TextEditingController> otpControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  late Timer _timer;
  int _remainingSeconds = 60;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _remainingSeconds = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds == 0) {
        timer.cancel();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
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
              SizedBox(height: 63.h),
              _buildOtpInputs(),
              SizedBox(height: 24.h),
              Text(
                _remainingSeconds > 0
                    ? "Resend OTP in ${_formatTime(_remainingSeconds)}"
                    : "You can resend the OTP now",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.carmine_pink,
                ),
              ),
              SizedBox(height: 56.h),
              _buildLoginButton(),
              if (_remainingSeconds == 0)
                TextButton(
                  onPressed: () {
                    // TODO: Add resend OTP logic here
                    _startTimer();
                  },
                  child: Text(
                    "Resend OTP",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primary_color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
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
            "OTP Verification",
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
            "Enter the Code we just sent you on your\nRegistered Email ID",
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

  Widget _buildOtpInputs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (index) {
        return SizedBox(
          width: 60.w,
          height: 70.h,
          child: TextFormField(
            controller: otpControllers[index],
            focusNode: focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w700),
            decoration: InputDecoration(
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.slate_gray),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.primary_color),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index < 3) {
                FocusScope.of(context).requestFocus(focusNodes[index + 1]);
              } else if (value.isEmpty && index > 0) {
                FocusScope.of(context).requestFocus(focusNodes[index - 1]);
              }
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return '';
              }
              return null;
            },
          ),
        );
      }),
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: AppButton(
        text: "Verify",
        onPressed: () {
          if (_formKey.currentState?.validate() ?? false) {
            final otpCode = otpControllers.map((e) => e.text).join();
            print("Entered OTP: $otpCode");

            // Show success dialog
            showSuccessDialog(context, "OTP Verified Successfully");

            // Wait 2 seconds and navigate to ChangePassword screen
            Future.delayed(const Duration(seconds: 2), () {
              Navigator.of(context, rootNavigator: true).pop(); // Close dialog
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangePassword()),
              );
            });
          }
        },
      ),
    );
  }
}
