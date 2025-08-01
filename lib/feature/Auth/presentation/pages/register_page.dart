import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/widgets/app_button.dart';
import 'package:myapp/core/widgets/login_text_field.dart';
import 'package:country_code_picker/country_code_picker.dart';
import '../../../../core/utils/colors.dart';
import '../../../../core/widgets/base_widgets.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String selectedCountryCode = "+91";
  bool isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> createUserWithEmailAndPassword() async {
    setState(() => _isLoading = true);
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      // Save user info to Firestore (optional)
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set({
            'fullName': fullNameController.text.trim(),
            'email': emailController.text.trim(),
            'mobile': mobileController.text.trim(),
            'countryCode': selectedCountryCode,
            'uid': userCredential.user!.uid,
            'createdAt': FieldValue.serverTimestamp(),
          });

      _showSnackbar("Registration successful!", isSuccess: true);
      Navigator.pushReplacementNamed(
        context,
        RouteName.login,
      ); // or home screen
    } on FirebaseAuthException catch (e) {
      _showSnackbar(e.message ?? "Registration failed", isSuccess: false);
    } catch (e) {
      _showSnackbar("Something went wrong", isSuccess: false);
    } finally {
      setState(() => _isLoading = false);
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
    fullNameController.dispose();
    emailController.dispose();
    dobController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Register",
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
            _buildRegisterForm(),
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
          "Create Account",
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

  Widget _buildRegisterForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTextFieldSection("Full Name", _buildFullNameField()),
          SizedBox(height: 20.h),
          _buildTextFieldSection("Email", _buildEmailField()),
          SizedBox(height: 20.h),
          _buildTextFieldSection("Mobile No.", _buildMobileField()),
          SizedBox(height: 20.h),
          _buildTextFieldSection("Set Password", _buildPasswordField()),
          SizedBox(height: 32.h),
          _buildRegisterButton(),
          SizedBox(height: 24.h),
          _buildDividerWithText(),
          SizedBox(height: 20.h),
          _buildQuickLoginOptions(),
          SizedBox(height: 20.h),
          _buildAlreadyRegisteredText(context), // 👈 Add this here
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

  Widget _buildFullNameField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.USER,
      hinttext: "Enter your full name",
      controller: fullNameController,
      shouldSanitize: true,
      keyboardType: TextInputType.name,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Full name is required";
        }
        return null;
      },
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

  Widget _buildMobileField() {
    return Login_Text_Field(
      controller: mobileController,
      prefixIcon: null,
      hinttext: "Enter your mobile number",
      keyboardType: TextInputType.phone,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Mobile number is required";
        }
        if (value.length < 6) {
          return "Enter a valid mobile number";
        }
        return null;
      },
      customPrefixWidget: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CountryCodePicker(
            onChanged: (code) {
              setState(() {
                selectedCountryCode = code.dialCode ?? "+91";
              });
            },
            initialSelection: 'IN',
            favorite: const ['+91', 'IN'],
            padding: EdgeInsets.zero,
          ),
          VerticalDivider(color: Colors.grey.shade300, thickness: 1),
        ],
      ),
    );
  }

  Widget _buildPasswordField() {
    return Login_Text_Field(
      prefixIcon: ImageConstant.LOCK,
      hinttext: "Set your password",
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

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: AppButton(
        text: "Register",
        onPressed: () async {
          if (_formKey.currentState?.validate() ?? false) {
            await createUserWithEmailAndPassword();
          }
        },
      ),
    );
  }

  Widget _buildAlreadyRegisteredText(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account? ",
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.gun_metal.withOpacity(0.8),
            fontFamily: 'SF Pro Display',
            fontWeight: FontWeight.w500,
          ),
        ),
        InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              RouteName.login,
            ); // or Navigator.pushNamed(context, RoutePaths.login);
          },
          child: Text(
            "Log In",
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
      child: SvgPicture.asset(iconPath, width: 35.w, height: 45.h),
    );
  }
}
