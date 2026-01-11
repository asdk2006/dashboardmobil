import 'package:adminpanelnew/app/utiles/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:iconsax/iconsax.dart';
import '../../layout/dashboard_layout.dart';
import '../../theme/app_theme.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);

    return DashboardLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page header
          Text(
            'dashboard'.tr,
            style: TextStyle(
              fontSize: isMobile ? 24.sp : 28.sp,
              fontWeight: FontWeight.bold,
              color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'whats_happening'.tr,
            style: TextStyle(
              fontSize: isMobile ? 13.sp : 14.sp,
              color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
            ),
          ),
          
          SizedBox(height: isMobile ? 24.h : 32.h),
          
          // Stats cards
          ResponsiveBuilder(
            mobile: (context) => _buildMobileStats(context),
            tablet: (context) => _buildTabletStats(context),
            desktop: (context) => _buildDesktopStats(context),
          ),
          
          SizedBox(height: isMobile ? 24.h : 32.h),
          
          // Charts section
          ResponsiveBuilder(
            mobile: (context) => Column(
              children: [
                _buildRevenueChart(context),
                SizedBox(height: 24.h),
                _buildSalesChart(context),
              ],
            ),
            desktop: (context) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: _buildRevenueChart(context),
                ),
                SizedBox(width: 24.w),
                Expanded(
                  child: _buildSalesChart(context),
                ),
              ],
            ),
          ),
          
          SizedBox(height: isMobile ? 24.h : 32.h),
          
          // Recent transactions
          _buildRecentTransactions(context),
        ],
      ),
    );
  }

  Widget _buildMobileStats(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childAspectRatio: 1.3,
      children: [
         _buildStatCard(context, title: 'sales'.tr, value: '245k',change:  '+15%',isPositive:  true,icon:  Iconsax.shopping_cart,color:  AppTheme.primaryColor),
        _buildStatCard(context, title: 'customers'.tr,value:  '12.5k', change: '+8%',isPositive:  true,icon:  Iconsax.user,color:  AppTheme.successColor),
        _buildStatCard(context, title: 'products'.tr, value: '1.4k',change:  '-3%', isPositive: true,icon:  Iconsax.box,color:  AppTheme.warningColor),
        _buildStatCard(context, title: 'revenue'.tr, value: '\$88k',change:  '+22%',isPositive:  true,icon:  Iconsax.dollar_circle,color:  AppTheme.infoColor),
      ],
    );
  }

  Widget _buildTabletStats(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 20.w,
      mainAxisSpacing: 20.h,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(context, title: 'sales'.tr, value: '245k',change:  '+15%',isPositive:  true,icon:  Iconsax.shopping_cart,color:  AppTheme.primaryColor),
        _buildStatCard(context, title: 'customers'.tr,value:  '12.5k', change: '+8%',isPositive:  true,icon:  Iconsax.user,color:  AppTheme.successColor),
        _buildStatCard(context, title: 'products'.tr, value: '1.4k',change:  '-3%', isPositive: true,icon:  Iconsax.box,color:  AppTheme.warningColor),
        _buildStatCard(context, title: 'revenue'.tr, value: '\$88k',change:  '+22%',isPositive:  true,icon:  Iconsax.dollar_circle,color:  AppTheme.infoColor),
      ],
    );
  }

  Widget _buildDesktopStats(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      crossAxisSpacing: 24.w,
      mainAxisSpacing: 24.h,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(context, title: 'sales'.tr, value: '245k',change:  '+15%',isPositive:  true,icon:  Iconsax.shopping_cart,color:  AppTheme.primaryColor),
        _buildStatCard(context, title: 'customers'.tr,value:  '12.5k', change: '+8%',isPositive:  true,icon:  Iconsax.user,color:  AppTheme.successColor),
        _buildStatCard(context, title: 'products'.tr, value: '1.4k',change:  '-3%', isPositive: true,icon:  Iconsax.box,color:  AppTheme.warningColor),
        _buildStatCard(context, title: 'revenue'.tr, value: '\$88k',change:  '+22%',isPositive:  true,icon:  Iconsax.dollar_circle,color:  AppTheme.infoColor),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required String change,
    required bool isPositive,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 24.sp,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: isPositive 
                        ? AppTheme.successColor.withOpacity(0.12)
                        : AppTheme.dangerColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Text(
                    change,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: isPositive ? AppTheme.successColor : AppTheme.dangerColor,
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueChart(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16.w : 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'revenue_chart'.tr,
                      style: TextStyle(
                        fontSize: isMobile ? 16.sp : 18.sp,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'last_6_months'.tr,
                      style: TextStyle(
                        fontSize: isMobile ? 12.sp : 13.sp,
                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
                Icon(
                  Iconsax.more,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ],
            ),
            SizedBox(height: isMobile ? 16.h : 24.h),
            Container(
              height: isMobile ? 150.h : 200.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.primaryColor.withOpacity(0.3),
                    AppTheme.primaryColor.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Center(
                child: Text(
                  'Chart Placeholder',
                  style: TextStyle(
                    color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesChart(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16.w : 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'sales_overview'.tr,
              style: TextStyle(
                fontSize: isMobile ? 16.sp : 18.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: isMobile ? 16.h : 24.h),
            _buildSalesItem(context, 'Product A', 45, AppTheme.primaryColor),
            SizedBox(height: 16.h),
            _buildSalesItem(context, 'Product B', 32, AppTheme.successColor),
            SizedBox(height: 16.h),
            _buildSalesItem(context, 'Product C', 23, AppTheme.warningColor),
          ],
        ),
      ),
    );
  }

  Widget _buildSalesItem(BuildContext context, String name, int percentage, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: isMobile ? 13.sp : 14.sp,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: isMobile ? 13.sp : 14.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8.h,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16.w : 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'recent_transactions'.tr,
              style: TextStyle(
                fontSize: isMobile ? 16.sp : 18.sp,
                fontWeight: FontWeight.w600,
                color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
              ),
            ),
            SizedBox(height: isMobile ? 16.h : 24.h),
            _buildTransactionItem(
              context,
              'payment_from'.trParams({'name': 'John Doe'}),
              '\$250.00',
              'today'.tr + ', 10:30 AM',
              Iconsax.arrow_down,
              AppTheme.successColor,
            ),
            Divider(height: 32.h),
            _buildTransactionItem(
              context,
              'payment_to'.trParams({'name': 'Supplier'}),
              '\$890.00',
              'yesterday'.tr + ', 3:45 PM',
              Iconsax.arrow_up,
              AppTheme.dangerColor,
            ),
            Divider(height: 32.h),
            _buildTransactionItem(
              context,
              'payment_from'.trParams({'name': 'Jane Smith'}),
              '\$450.00',
              'days_ago'.trParams({'count': '2'}),
              Iconsax.arrow_down,
              AppTheme.successColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionItem(
    BuildContext context,
    String title,
    String amount,
    String time,
    IconData icon,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = Responsive.isMobile(context);
    
    return Row(
      children: [
        Container(
          width: isMobile ? 36.w : 40.w,
          height: isMobile ? 36.w : 40.w,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: color, size: isMobile ? 18.sp : 20.sp),
        ),
        SizedBox(width: isMobile ? 12.w : 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: isMobile ? 13.sp : 14.sp,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                time,
                style: TextStyle(
                  fontSize: isMobile ? 11.sp : 12.sp,
                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                ),
              ),
            ],
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isMobile ? 14.sp : 16.sp,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}