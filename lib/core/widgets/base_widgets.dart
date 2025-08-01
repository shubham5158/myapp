import 'package:flutter/material.dart';
import 'package:myapp/core/constant/custom_appbar.dart';

class BaseWidget {
  final String appBarTitle;
  final bool isAppbarVisible;
  final bool isBottomNavigationEnable;
  final Widget body;
  final BuildContext context;
  bool? actionsOne = false;
  Function? onClickAttachment;
  Widget bottomNavigation;
  // final Widget? drawer;

  BaseWidget(
    this.appBarTitle,
    this.isAppbarVisible,
    this.isBottomNavigationEnable,
    this.body,
    this.context, {
    this.actionsOne = false,
    this.bottomNavigation = const SizedBox(),
    // Suggested code may be subject to a license. Learn more: ~LicenseLog:643053088.
    this.onClickAttachment,
    // this.drawer,
  });

  Widget baseScaffold() {
    return Scaffold(
      backgroundColor: Colors.white,

      // Conditional AppBar
      appBar: isAppbarVisible ? CustomAppBar(title: appBarTitle) : null,
      // drawer: drawer,
      // Body Content
      body: body,

      // Conditional Bottom Navigation Bar
      bottomNavigationBar:
          isBottomNavigationEnable
              ? BottomNavigationBar(
                backgroundColor: Colors.white,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: 'Search',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
                currentIndex: 0, // Set default selected index
                onTap: (index) {
                  // Handle navigation based on the selected index
                },
              )
              : null, // BottomNavigationBar is null when not visible
    );
  }

  Widget baseScaffoldBottomNavigation() {
    return Scaffold(
      backgroundColor: Colors.white,

      // Conditional AppBar
      appBar:
          isAppbarVisible
              ? CustomAppBar(
                title: appBarTitle,
                onActionPressed: onClickAttachment,
                showActionButton: actionsOne!,
              )
              : null,

      // Body Content
      body: body,

      // Conditional Bottom Navigation Bar
      bottomNavigationBar:
          bottomNavigation, // BottomNavigationBar is null when not visible
    );
  }
}
