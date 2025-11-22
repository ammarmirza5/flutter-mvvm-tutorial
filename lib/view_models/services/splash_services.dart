import 'dart:async';

import 'package:flutter_getx/res/routes/routes_names.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SplashServices {
  void isLogin() {
    // Your logic here
    Timer(const Duration(seconds: 3), () {
      Get.offNamed(RoutesNames.loginScreen);
    });
  }
}
