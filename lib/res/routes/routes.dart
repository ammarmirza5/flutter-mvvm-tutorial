import 'package:flutter_getx/res/routes/routes_names.dart';
import 'package:flutter_getx/view/home/home.dart';
import 'package:flutter_getx/view/login/login.dart';
import 'package:flutter_getx/view/splash_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

class AppRoutes {
  static appRoutes() => [
    GetPage(
      name: RoutesNames.splashScreen,
      page: () => const SplashScreen(),
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: RoutesNames.loginScreen,
      page: () => const LoginScreen(),
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: RoutesNames.homeScreen,
      page: () => const HomeScreen(),
      transitionDuration: Duration(milliseconds: 250),
      transition: Transition.leftToRight,
    ),
  ];
}
