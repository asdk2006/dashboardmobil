import 'package:adminpanelnew/app/pages/dashborad/dashboard.dart';
import 'package:adminpanelnew/app/pages/setting/setting_page.dart';
import 'package:adminpanelnew/app/pages/users/users-detailes.dart';
import 'package:adminpanelnew/app/pages/users/userslist_page.dart';
import 'package:get/get.dart';
import '../pages/auth/login_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String settings = '/settings';
  static const String usersList = '/users';
  static const String userDetails = '/users/:id';

  static List<GetPage> routes = [
    GetPage(
      name: login,
      page: () => const LoginPage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: dashboard,
      page: () => const DashboardPage(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: settings,
      page: () => const SettingsPage(),
      transition: Transition.fadeIn,
    ),
    // GetPage(
    //   name: usersList,
    //   page: () => const UsersListPage(),
    //   transition: Transition.fadeIn,
    // ),
    // GetPage(
    //   name: userDetails,
    //   page: () => const UserDetailsPage(),
    //   transition: Transition.fadeIn,
    // ),
  ];
}