import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/constant/image_constant.dart';
import 'package:myapp/core/routes/route_name.dart';
import 'package:myapp/core/utils/colors.dart';
import '../../../../core/widgets/base_widgets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _searchController = TextEditingController();
  // final String branchName = "saraswati vidhya mandir & Jr college";

  // final List<Map<String, dynamic>> users = [
  //   {'name': 'Fees and Payment'},
  //   {'name': 'LO and Lesson Plans'},
  //   {'name': 'Pre Primary Evaluation'},
  //   {'name': 'Select Language - English'},
  //   {'name': 'Change Password'},
  //   {'name': 'Logout'},
  //   {'name': 'Code of conduct'},
  //   {'name': 'Privacy Policy'},
  //   {'name': 'Help'},
  //   {'name': 'Contact Us'},
  // ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      "Home",
      false,
      false,
      buildBody(),
      context,
    ).baseScaffold();
  }

  Widget buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          children: [
            SizedBox(height: 16.h),
            _headerContainer(),
            SizedBox(height: 24.h),
            _featureCardSection(),
            SizedBox(height: 24.h),
            _dashboardFeatureSection(),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }

  Widget _headerContainer() {
    return Stack(
      children: [
        Container(
          decoration: ShapeDecoration(
            color: const Color(0xFF00A0B2),
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1.w, color: AppColors.primary_color),
              borderRadius: BorderRadius.circular(30.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        print("Avatar tapped");
                        Navigator.pushNamed(context, RouteName.profile);
                      },
                      child: CircleAvatar(
                        radius: 24.r,
                        backgroundColor: Colors.grey.shade200,
                        child: SvgPicture.asset(
                          ImageConstant.GOOGLE,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Text(
                              "saraswati vidhya mandir & Jr college",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Padding(
                            padding: EdgeInsets.only(right: 35.w),
                            child: Text(
                              'Hello Shubham!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Padding(
                            padding: EdgeInsets.only(right: 35.w),
                            child: Text(
                              'StudentID_0420',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // 🎨 Top-right decorative circle
        Positioned(
          top: -40,
          right: -105,
          child: Container(
            width: 320.w,
            height: 225.h,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.19),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // 🎨 Bottom-right decorative circle
        Positioned(
          // bottom: -60,
          right: -100,
          top: -25,
          child: Container(
            width: 245.w,
            height: 160.h,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    String title,
    String subtitle,
    Color color,
    String svgAssetPath,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(17.r), // Entire card rounded
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 10.w,
              right: 10.w,
              top: 10.h,
              bottom: 20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            // left: 95,
            child: Container(
              width: 50.w,
              height: 65.h,
              decoration: BoxDecoration(
                color: const Color(0xFF1C5575),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(70.r),
                  bottomRight: Radius.circular(17.r), // to match main card
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: 12.w, top: 5.h),
                child: Center(
                  child: SvgPicture.asset(
                    svgAssetPath,
                    width: 30.w,
                    height: 30.h,
                    // color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureCardSection() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _buildFeatureCard(
          'Teacher connect',
          'Stay Engaged',
          const Color(0xFF00A0B2),
          ImageConstant.TEACHERCONNECT,
        ),
        _buildFeatureCard(
          'Homework',
          'Work assignment',
          const Color(0xFF00A0B2),
          ImageConstant.HOMEWORK,
        ),
        _buildFeatureCard(
          'Messages',
          'Stay Engaged',
          const Color(0xFF00A0B2),
          ImageConstant.MESSAGE,
        ),
        _buildFeatureCard(
          'Attendance',
          'Present',
          const Color(0xFF00A0B2),
          ImageConstant.ATTENDENCE,
        ),
        _buildFeatureCard(
          'Notices',
          'Stay informed',
          const Color(0xFF00A0B2),
          ImageConstant.NOTICE,
        ),
        _buildFeatureCard(
          'Student Information',
          '',
          const Color(0xFF00A0B2),
          ImageConstant.STUDENTINFO,
        ),
      ],
    );
  }

  Widget _buildIconCard(String title, String svgAssetPath) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          svgAssetPath,
          height: 56.h,
          width: 56.w,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 8.h),
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: const Color(0xFF263238),
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _dashboardFeatureSection() {
    return Container(
      padding: EdgeInsets.only(top: 26.h, left: 22.w),
      decoration: ShapeDecoration(
        // color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: AppColors.primary_color),
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        mainAxisSpacing: 5,
        crossAxisSpacing: 10,
        childAspectRatio: 0.85,
        children: [
          _buildIconCard('Calendar', ImageConstant.CALENDER1),
          _buildIconCard('Student\nDashboard', ImageConstant.DASHBOARD),
          _buildIconCard('Timetable', ImageConstant.TIMETABLE),
          _buildIconCard('Exams &\nEvaluations', ImageConstant.EXAM),
          _buildIconCard('Gallery', ImageConstant.GALLERY),
          _buildIconCard('Online\nAssessment', ImageConstant.ASSESMENT),
        ],
      ),
    );
  }
}
