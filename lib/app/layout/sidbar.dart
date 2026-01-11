import 'package:adminpanelnew/app/controller/localcontroler.dart';
import 'package:adminpanelnew/app/route/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../theme/app_theme.dart';

class Sidebar extends StatelessWidget {
  final bool isCollapsed;
  final VoidCallback onToggle;

  const Sidebar({
    super.key,
    required this.isCollapsed,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localeController = Get.find<LocaleController>();
    final width = isCollapsed ? 80.w : 260.w;

    return Directionality(
      textDirection: localeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
      width: width,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCardBg : Colors.white,
        border: Border(
          right: BorderSide(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo
          Container(
            height: 70.h,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppTheme.primaryColor, Color(0xFF9055FF)],
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: const Center(
                    child: Icon(Iconsax.layer, color: Colors.white),
                  ),
                ),
                if (!isCollapsed) ...[
                  SizedBox(width: 12.w),
                  Text(
                    'لوحة تحكم',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          Divider(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            height: 1,
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              children: [
                _buildMenuItem(
                  context,
                  icon: Iconsax.home,
                  title: 'Dashboard',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.chart,
                  title: 'Analytics',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.shopping_cart,
                  title: 'E-Commerce',
                  route: AppRoutes.dashboard,
                ),
                
                if (!isCollapsed)
                  Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 8.h),
                    child: Text(
                      'APPS & PAGES',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                
                _buildMenuItem(
                  context,
                  icon: Iconsax.ticket_expired ,
                  title: 'Email',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.message,
                  title: 'Chat',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.calendar,
                  title: 'Calendar',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.note,
                  title: 'Invoice',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.user,
                  title: 'Users',
                  route: AppRoutes.usersList,
                ),
                
                if (!isCollapsed)
                  Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 8.h),
                    child: Text(
                      'USER INTERFACE',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                
                _buildMenuItem(
                  context,
                  icon: Iconsax.element_3,
                  title: 'Components',
                  route: AppRoutes.dashboard,
                ),
                _buildMenuItem(
                  context,
                  icon: Iconsax.setting_2,
                  title: 'Settings',
                  route: AppRoutes.settings,
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String route,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentRoute = Get.currentRoute;
    final isActive = currentRoute == route;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 2.h),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Get.toNamed(route),
          borderRadius: BorderRadius.circular(8.r),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isActive
                  ? AppTheme.primaryColor.withOpacity(0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20.sp,
                  color: isActive
                      ? AppTheme.primaryColor
                      : isDark
                          ? AppTheme.darkTextPrimary
                          : AppTheme.lightTextPrimary,
                ),
                if (!isCollapsed) ...[
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                        color: isActive
                            ? AppTheme.primaryColor
                            : isDark
                                ? AppTheme.darkTextPrimary
                                : AppTheme.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}