import 'package:adminpanelnew/app/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../theme/app_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _obscurePassword = true.obs;
  final _rememberMe = false.obs;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 768;
          
          return Row(
            children: [
              // Left side - Illustration (hidden on mobile)
              if (!isMobile)
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppTheme.primaryColor,
                          AppTheme.primaryColor.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Iconsax.security_safe,
                            size: 120.sp,
                            color: Colors.white,
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            'welcome_back'.tr,
                            style: TextStyle(
                              fontSize: 32.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'sign_in_account'.tr,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              
              // Right side - Login form
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(isMobile ? 24.w : 48.w),
                  child: Center(
                    child: SingleChildScrollView(
                      child: Container(
                        constraints: BoxConstraints(maxWidth: 450.w),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Logo for mobile
                              if (isMobile)
                                Center(
                                  child: Container(
                                    width: 60.w,
                                    height: 60.w,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [AppTheme.primaryColor, Color(0xFF9055FF)],
                                      ),
                                      borderRadius: BorderRadius.circular(12.r),
                                    ),
                                    child: const Center(
                                      child: Icon(Iconsax.layer, color: Colors.white, size: 32),
                                    ),
                                  ),
                                ),
                              
                              if (isMobile) SizedBox(height: 32.h),
                              
                              Text(
                                'welcome_back'.tr,
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'sign_in_account'.tr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                                ),
                              ),
                              
                              SizedBox(height: 32.h),
                              
                              // Email field
                              Text(
                                'email'.tr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              TextFormField(
                                controller: _emailController,
                                decoration: InputDecoration(
                                  hintText: 'enter_email'.tr,
                                  prefixIcon: const Icon(Iconsax.sms),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'field_required'.trParams({'field': 'email'.tr});
                                  }
                                  return null;
                                },
                              ),
                              
                              SizedBox(height: 20.h),
                              
                              // Password field
                              Text(
                                'password'.tr,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                  color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Obx(() => TextFormField(
                                controller: _passwordController,
                                obscureText: _obscurePassword.value,
                                decoration: InputDecoration(
                                  hintText: '••••••••',
                                  prefixIcon: const Icon(Iconsax.lock),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword.value 
                                          ? Iconsax.eye_slash 
                                          : Iconsax.eye,
                                    ),
                                    onPressed: () {
                                      _obscurePassword.value = !_obscurePassword.value;
                                    },
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'field_required'.trParams({'field': 'password'.tr});
                                  }
                                  return null;
                                },
                              )),
                              
                              SizedBox(height: 16.h),
                              
                              // Remember me & Forgot password
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() => Row(
                                    children: [
                                      Checkbox(
                                        value: _rememberMe.value,
                                        onChanged: (value) {
                                          _rememberMe.value = value ?? false;
                                        },
                                        activeColor: AppTheme.primaryColor,
                                      ),
                                      Text(
                                        'remember_me'.tr,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary,
                                        ),
                                      ),
                                    ],
                                  )),
                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      'forgot_password'.tr,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              SizedBox(height: 24.h),
                              
                              // Login button
                              Obx(() => SizedBox(
                                width: double.infinity,
                                height: 48.h,
                                child: ElevatedButton(
                                  onPressed: authController.isLoading.value
                                      ? null
                                      : () {
                                          if (_formKey.currentState!.validate()) {
                                            authController.login(
                                              _emailController.text,
                                              _passwordController.text,
                                            );
                                          }
                                        },
                                  child: authController.isLoading.value
                                      ? SizedBox(
                                          width: 24.w,
                                          height: 24.w,
                                          child: const CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text('login'.tr),
                                ),
                              )),
                              
                              SizedBox(height: 24.h),
                              
                              // Sign up link
                              Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'new_on_platform'.tr + ' ',
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        color: isDark ? AppTheme.darkTextSecondary : AppTheme.lightTextSecondary,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: Text(
                                        'create_account'.tr,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: AppTheme.primaryColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}