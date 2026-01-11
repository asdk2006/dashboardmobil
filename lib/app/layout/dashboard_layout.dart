import 'package:adminpanelnew/app/layout/sidbar.dart';
import 'package:adminpanelnew/app/utiles/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'topbar.dart';

class DashboardLayout extends StatefulWidget {
  final Widget child;
  
  const DashboardLayout({
    super.key,
    required this.child,
  });

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  final RxBool isSidebarCollapsed = false.obs;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final isDesktop = Responsive.isDesktop(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: isMobile
          ? Drawer(
              child: Sidebar(
                isCollapsed: false,
                onToggle: () {
                  Navigator.pop(context);
                },
              ),
            )
          : null,
      body: Row(
        children: [
          // Sidebar for desktop and tablet
          if (isDesktop || isTablet)
            Obx(() => Sidebar(
              isCollapsed: isSidebarCollapsed.value && isDesktop,
              onToggle: () {
                if (isDesktop) {
                  isSidebarCollapsed.value = !isSidebarCollapsed.value;
                }
              },
            )),
          
          // Main content area
          Expanded(
            child: Column(
              children: [
                Topbar(
                  onMenuTap: () {
                    if (isMobile) {
                      _scaffoldKey.currentState?.openDrawer();
                    } else if (isDesktop) {
                      isSidebarCollapsed.value = !isSidebarCollapsed.value;
                    }
                  },
                ),
                Expanded(
                  child: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: SingleChildScrollView(
                      padding: Responsive.pagePadding(context),
                      child: widget.child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}