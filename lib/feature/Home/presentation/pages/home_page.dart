import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:myapp/core/utils/colors.dart';

import '../../../../core/widgets/base_widgets.dart';

class SchoolDashboardPage extends StatefulWidget {
  const SchoolDashboardPage({super.key});

  @override
  State<SchoolDashboardPage> createState() => _SchoolDashboardPageState();
}

class _SchoolDashboardPageState extends State<SchoolDashboardPage> {
  final TextEditingController _searchController = TextEditingController();
  final String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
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
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              height: 190.h,
              width: 362.w,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(color: AppColors.primary_color, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Burger menu icon on the left
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.menu,
                          color: Colors.black54,
                          size: 28,
                        ),
                      ),

                      const SizedBox(width: 8),

                      // School Info in the middle, expanded to take available space
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          Text(
                            'Vidyanchal High School',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Hello Chetan!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color:  Color(0xFF263238),
                              fontSize: 20.sp,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      // Profile avatar on the right
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFF4A90E2),
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search',
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Main Feature Cards Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: [
                _buildFeatureCard(
                  'Teacher connect',
                  'Stay Engaged',
                  const Color(0xFF2E7D32),
                  Icons.person,
                ),
                _buildFeatureCard(
                  'Homework',
                  'Work assignment',
                  const Color(0xFF00BCD4),
                  Icons.assignment,
                ),
                _buildFeatureCard(
                  'Messages',
                  'Stay Engaged',
                  const Color(0xFF00BCD4),
                  Icons.message,
                ),
                _buildFeatureCard(
                  'Attendance',
                  'Present',
                  const Color(0xFF00BCD4),
                  Icons.check_circle,
                ),
                _buildFeatureCard(
                  'Notices',
                  'Stay informed',
                  const Color(0xFF00BCD4),
                  Icons.notifications,
                ),
                _buildFeatureCard(
                  'Student Information',
                  '',
                  const Color(0xFF00BCD4),
                  Icons.info,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Bottom Icons Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 1.0,
              children: [
                _buildIconCard('Calendar', Icons.calendar_today, Colors.orange),
                _buildIconCard(
                  'Student\nDashboard',
                  Icons.dashboard,
                  Colors.blue,
                ),
                _buildIconCard('Timetable', Icons.schedule, Colors.green),
                _buildIconCard('Exams &\nEvaluations', Icons.quiz, Colors.grey),
                _buildIconCard('Gallery', Icons.photo_library, Colors.teal),
                _buildIconCard(
                  'Online\nAssessment',
                  Icons.computer,
                  Colors.purple,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    String title,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Icon(icon, color: Colors.white.withOpacity(0.8), size: 24),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconCard(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
