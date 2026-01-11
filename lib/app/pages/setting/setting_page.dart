import 'package:adminpanelnew/app/controller/localcontroler.dart';
import 'package:adminpanelnew/app/controller/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../layout/dashboard_layout.dart';
import '../../theme/app_theme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return DashboardLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page header
          Text(
            'settings'.tr,
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'manage_settings'.tr,
            style: TextStyle(
              fontSize: 14.sp,
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
            ),
          ),
          
          SizedBox(height: 32.h),
          
          // Settings sections
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 768;
              
              return isMobile
                  ? Column(
                      children: [
                        _buildAccountSettings(context),
                        SizedBox(height: 24.h),
                        _buildAppearanceSettings(context, themeController, localeController),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildAccountSettings(context),
                        ),
                        SizedBox(width: 24.w),
                        Expanded(
                          child:                           _buildAppearanceSettings(context, themeController, localeController),
                        ),
                      ],
                    );
            },
          ),
          
          SizedBox(height: 24.h),
          
          _buildNotificationSettings(context),
          
          SizedBox(height: 24.h),
          
          _buildSecuritySettings(context),
        ],
      ),
    );
  }

  Widget _buildAccountSettings(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Iconsax.user,
                  size: 20.sp,
                  color: AppTheme.primaryColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Account Settings',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 24.h),
            
            Text(
              'Username',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            TextFormField(
              initialValue: 'admin',
              decoration: const InputDecoration(
                hintText: 'Enter username',
              ),
            ),
            
            SizedBox(height: 20.h),
            
            Text(
              'Email',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            TextFormField(
              initialValue: 'admin@example.com',
              decoration: const InputDecoration(
                hintText: 'Enter email',
              ),
            ),
            
            SizedBox(height: 20.h),
            
            Text(
              'Phone',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            TextFormField(
              initialValue: '+1 234 567 8900',
              decoration: const InputDecoration(
                hintText: 'Enter phone',
              ),
            ),
            
            SizedBox(height: 24.h),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.snackbar(
                    'Success',
                    'Account settings updated',
                    snackPosition: SnackPosition.TOP,
                  );
                },
                child: const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppearanceSettings(BuildContext context, ThemeController themeController, LocaleController localeController) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Iconsax.brush,
                  size: 20.sp,
                  color: AppTheme.primaryColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'appearance'.tr,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 24.h),
            
            Obx(() => SwitchListTile(
              value: themeController.isDarkMode.value,
              onChanged: (value) => themeController.toggleTheme(),
              title: Text(
                'dark_mode'.tr,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'enable_dark_theme'.tr,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              activeColor: AppTheme.primaryColor,
              contentPadding: EdgeInsets.zero,
            )),
            
            SizedBox(height: 16.h),
            
            Text(
              'language'.tr,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Obx(() => DropdownButtonFormField<String>(
              value: localeController.isArabic ? 'ar' : 'en',
              decoration: InputDecoration(
                hintText: 'select_language'.tr,
              ),
              items: [
                DropdownMenuItem(value: 'en', child: Text('english'.tr)),
                DropdownMenuItem(value: 'ar', child: Text('arabic'.tr)),
              ],
              onChanged: (value) {
                if (value != null) {
                  localeController.changeLocale(value);
                }
              },
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationSettings(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Iconsax.notification,
                  size: 20.sp,
                  color: AppTheme.primaryColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            SwitchListTile(
              value: true,
              onChanged: (value) {},
              title: Text(
                'Email Notifications',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'Receive email updates',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              activeColor: AppTheme.primaryColor,
              contentPadding: EdgeInsets.zero,
            ),
            
            SwitchListTile(
              value: false,
              onChanged: (value) {},
              title: Text(
                'Push Notifications',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'Receive push notifications',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              activeColor: AppTheme.primaryColor,
              contentPadding: EdgeInsets.zero,
            ),
            
            SwitchListTile(
              value: true,
              onChanged: (value) {},
              title: Text(
                'SMS Notifications',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'Receive SMS alerts',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              activeColor: AppTheme.primaryColor,
              contentPadding: EdgeInsets.zero,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecuritySettings(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Iconsax.security,
                  size: 20.sp,
                  color: AppTheme.primaryColor,
                ),
                SizedBox(width: 12.w),
                Text(
                  'Security',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Iconsax.lock,
                  color: AppTheme.primaryColor,
                  size: 20.sp,
                ),
              ),
              title: Text(
                'Change Password',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'Update your password',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              trailing: Icon(
                Iconsax.arrow_right_3,
                size: 20.sp,
                color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
              ),
              onTap: () {},
            ),
            
            Divider(height: 32.h),
            
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Iconsax.shield_tick,
                  color: AppTheme.successColor,
                  size: 20.sp,
                ),
              ),
              title: Text(
                'Two-Factor Authentication',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                'Add extra security',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
              trailing: Icon(
                Iconsax.arrow_right_3,
                size: 20.sp,
                color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}