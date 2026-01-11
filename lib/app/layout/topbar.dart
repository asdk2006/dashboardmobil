import 'package:adminpanelnew/app/controller/auth_controller.dart';
import 'package:adminpanelnew/app/controller/theme_controller.dart';
import 'package:adminpanelnew/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class Topbar extends StatelessWidget {
  final VoidCallback onMenuTap;

  const Topbar({
    super.key,
    required this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authController = Get.find<AuthController>();
    final themeController = Get.find<ThemeController>();

    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCardBg : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          // Menu button (for mobile/sidebar toggle)
          IconButton(
            icon: const Icon(Iconsax.menu),
            onPressed: onMenuTap,
            color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
            tooltip: "Menu",
          ),

          SizedBox(width: 16.w),

          // Search bar
          Expanded(
            child: Container(
              constraints: BoxConstraints(maxWidth: 500.w),
              height: 44.h,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search anything...',
                  hintStyle: TextStyle(
                    color: isDark
                        ? AppTheme.darkTextSecondary
                        : AppTheme.lightTextSecondary,
                    fontSize: 14.sp,
                  ),
                  prefixIcon: Icon(
                    Iconsax.search_normal_1,
                    size: 20.sp,
                    color: isDark
                        ? AppTheme.darkTextSecondary
                        : AppTheme.lightTextSecondary,
                  ),
                  filled: true,
                  fillColor: isDark
                      ? AppTheme.darkBg
                      : AppTheme.lightBg,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: AppTheme.primaryColor,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const Spacer(),

          // Theme toggle
          Obx(() => IconButton(
                icon: Icon(
                  themeController.isDarkMode.value
                      ? Iconsax.sun_1
                      : Iconsax.moon,
                  size: 22.sp,
                ),
                onPressed: () => themeController.toggleTheme(),
                color:
                    isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                tooltip: "Toggle Theme",
              )),

          SizedBox(width: 12.w),

          // Notifications
          Stack(
            children: [
              IconButton(
                icon: const Icon(Iconsax.notification),
                onPressed: () {
                  // TODO: Open notifications panel
                },
                color:
                    isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                tooltip: "Notifications",
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 10.w,
                  height: 10.w,
                  decoration: const BoxDecoration(
                    color: AppTheme.dangerColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(width: 16.w),

          // User profile dropdown
          PopupMenuButton<String>(
            offset: Offset(0, 60.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            color: isDark ? AppTheme.darkCardBg : Colors.white,
            shadowColor: Colors.black.withOpacity(0.15),
            elevation: 8,
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Iconsax.user, size: 20.sp, color: isDark ? Colors.white70 : Colors.black87),
                    SizedBox(width: 12.w),
                    Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Iconsax.setting_2, size: 20.sp, color: isDark ? Colors.white70 : Colors.black87),
                    SizedBox(width: 12.w),
                    Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(
                      Iconsax.logout,
                      size: 20.sp,
                      color: AppTheme.dangerColor,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'Logout',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.dangerColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  // Get.toNamed('/profile');
                  break;
                case 'settings':
                  // Get.toNamed('/settings');
                  break;
                case 'logout':
                  authController.logout();
                  break;
              }
            },
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppTheme.primaryColor,
                  child: Obx(() => Text(
                        authController.userName.value
                                ?.substring(0, 1)
                                .toUpperCase() ??
                            'U',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                ),
                SizedBox(width: 12.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => Text(
                          authController.userName.value ?? 'Guest User',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppTheme.darkTextPrimary
                                : AppTheme.lightTextPrimary,
                          ),
                        )),
                    Text(
                      'Administrator',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isDark
                            ? AppTheme.darkTextSecondary
                            : AppTheme.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 8.w),
                Icon(
                  Iconsax.arrow_down_1,
                  size: 16.sp,
                  color: isDark
                      ? AppTheme.darkTextPrimary
                      : AppTheme.lightTextPrimary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}