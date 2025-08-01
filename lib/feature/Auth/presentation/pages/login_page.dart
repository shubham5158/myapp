import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/widgets/app_button.dart';
import 'package:myapp/core/widgets/login_text_field.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/widgets/base_widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  bool isPasswordVisible = false;
  bool rememberMe = false;
  final _formKey = GlobalKey<FormState>();


  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future<void> _handleLogin() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        _showSnackbar("Login Successful", isSuccess: true);

        Navigator.pushNamedAndRemoveUntil(
          context,
          RouteName.homepage,
          (route) => false,
        );
      } on FirebaseAuthException catch (e) {
        String errorMessage;

        switch (e.code) {
          case 'invalid-email':
            errorMessage = "Please enter a valid email address.";
            break;
          case 'user-disabled':
            errorMessage = "This user account has been disabled.";
            break;
          case 'user-not-found':
            errorMessage = "No user found with this email.";
            break;
          case 'wrong-password':
            errorMessage = "Incorrect password. Please try again.";
            break;
          default:
            errorMessage = "Login failed. Please check your credentials.";
        }

        _showSnackbar(errorMessage);
      } catch (e) {
        _showSnackbar("An unexpected error occurred. Please try again.");
      }
    }
  }

  void _showSnackbar(String message, {bool isSuccess = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Login",
      false,
      false,
      buildBody(),
      context,
    ).baseScaffold();
  }

  Widget buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 40.h),
            _buildLoginForm(),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          height: 215.h,
          width: 215.w,
          padding: EdgeInsets.all(16.w),
          child: SvgPicture.asset(
            ImageConstant.LOGO,
            fit: BoxFit.cover,
            color: AppColors.primary_color,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          "Welcome Back!",
          style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 20.sp,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextFieldSection("Email ID", _buildEmailField()),
          SizedBox(height: 20.h),
          _buildTextFieldSection("Password", _buildPasswordField()),
          SizedBox(height: 16.h),
          _buildRememberMeAndForgotPassword(),
          SizedBox(height: 32.h),
          _buildLoginButton(),
          SizedBox(height: 24.h),
          _buildDividerWithText(),
          SizedBox(height: 20.h),
          _buildQuickLoginOptions(),
          SizedBox(height: 20.h),
          _buildNoAccountText(),
        ],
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
      hinttext: "Enter your email",
      controller: emailController,
      shouldSanitize: true,
      keyboardType: TextInputType.emailAddress,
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

  Widget _buildPasswordField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.LOCK,
      hinttext: "Enter your password",
      controller: passwordController,
      obsecureText: !isPasswordVisible,
      shouldSanitize: true,
      keyboardType: TextInputType.visiblePassword,
      suffixIcon:
          isPasswordVisible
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

  Widget _buildRememberMeAndForgotPassword() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(
              width: 20.w,
              height: 20.w,
              child: Checkbox(
                value: rememberMe,
                onChanged: (value) {
                  setState(() {
                    rememberMe = value ?? false;
                  });
                },
                activeColor: AppColors.primary_color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              "Remember me",
              style: TextStyle(
                color: AppColors.gun_metal,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                fontFamily: 'SF Pro Display',
              ),
            ),
          ],
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, RouteName.forgot_password);
          },
          child: Text(
            "Forgot password?",
            style: TextStyle(
              color: AppColors.primary_color,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'SF Pro Display',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: AppButton(text: "Log In", onPressed: _handleLogin),
    );
  }

  Widget _buildDividerWithText() {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.chinese_black, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            "or continue with",
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.gun_metal,
              fontFamily: 'SF Pro Display',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.chinese_black, thickness: 1)),
      ],
    );
  }

  Widget _buildQuickLoginOptions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildQuickLoginButton(iconPath: ImageConstant.GOOGLE, onTap: () {}),
        _buildQuickLoginButton(iconPath: ImageConstant.APPLE, onTap: () {}),
        _buildQuickLoginButton(iconPath: ImageConstant.MOBILE, onTap: () {}),
      ],
    );
  }

  Widget _buildQuickLoginButton({
    required String iconPath,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(iconPath, width: 35.w, height: 35.h),
    );
  }

  Widget _buildNoAccountText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.gun_metal.withOpacity(0.8),
            fontFamily: 'SF Pro Display',
            fontWeight: FontWeight.w500,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, '/register');
          },
          child: Text(
            "Register",
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primary_color,
              fontFamily: 'SF Pro Display',
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
