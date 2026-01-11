import 'package:adminpanelnew/app/controller/localcontroler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../theme/app_theme.dart';

class LanguageSwitcher extends StatelessWidget {
  final bool showLabel;
  
  const LanguageSwitcher({
    super.key,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final localeController = Get.find<LocaleController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final isArabic = localeController.isArabic;
      
      return PopupMenuButton<String>(
        offset: Offset(0, 50.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: showLabel ? 12.w : 8.w,
            vertical: 8.h,
          ),
          decoration: BoxDecoration(
            color: isDark 
                ? AppTheme.darkBorder.withOpacity(0.3)
                : AppTheme.lightBorder.withOpacity(0.5),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Iconsax.global,
                size: 20.sp,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
              if (showLabel) ...[
                SizedBox(width: 8.w),
                Text(
                  isArabic ? 'العربية' : 'English',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Iconsax.arrow_down_1,
                  size: 16.sp,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ],
            ],
          ),
        ),
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 'en',
            child: Row(
              children: [
                const Text('🇺🇸', style: TextStyle(fontSize: 20)),
                SizedBox(width: 12.w),
                const Text('English'),
                if (!isArabic) ...[
                  const Spacer(),
                  Icon(
                    Iconsax.tick_circle5,
                    color: AppTheme.successColor,
                    size: 18.sp,
                  ),
                ],
              ],
            ),
            onTap: () => localeController.changeLocale('en'),
          ),
          PopupMenuItem(
            value: 'ar',
            child: Row(
              children: [
                const Text('🇸🇦', style: TextStyle(fontSize: 20)),
                SizedBox(width: 12.w),
                const Text('العربية'),
                if (isArabic) ...[
                  const Spacer(),
                  Icon(
                    Iconsax.tick_circle5,
                    color: AppTheme.successColor,
                    size: 18.sp,
                  ),
                ],
              ],
            ),
            onTap: () => localeController.changeLocale('ar'),
          ),
        ],
      );
    });
  }
}