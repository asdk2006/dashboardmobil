import 'package:adminpanelnew/app/controller/auth_controller.dart';
import 'package:adminpanelnew/app/controller/localcontroler.dart';
import 'package:adminpanelnew/app/controller/theme_controller.dart';
import 'package:get/get.dart';


class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ThemeController(), permanent: true);
    Get.put(LocaleController(), permanent: true);
    Get.put(AuthController(), permanent: true);
  }
}