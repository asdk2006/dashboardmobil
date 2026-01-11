import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  final Rx<Locale> currentLocale = const Locale('en', 'US').obs;

  @override
  void onInit() {
    super.onInit();
    loadLocalePreference();
  }

  void loadLocalePreference() {
    // Load from local storage - default to English
    currentLocale.value = const Locale('en', 'US');
  }

  void changeLocale(String languageCode) {
    Locale newLocale;
    
    if (languageCode == 'ar') {
      newLocale = const Locale('ar', 'SA');
    } else {
      newLocale = const Locale('en', 'US');
    }
    
    currentLocale.value = newLocale;
    Get.updateLocale(newLocale);
    
    // Save to local storage
    // Example: GetStorage().write('locale', languageCode);
  }

  bool get isArabic => currentLocale.value.languageCode == 'ar';
  bool get isEnglish => currentLocale.value.languageCode == 'en';
}