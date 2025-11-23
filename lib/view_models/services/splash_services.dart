import 'dart:async';

import 'package:flutter_getx/res/routes/routes_names.dart';
import 'package:flutter_getx/view_models/controllers/user_preferences/user_preference_model.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SplashServices {
  UserPreferenceModel userPreferenceModel = UserPreferenceModel();
  void isLogin() {
    userPreferenceModel.getUser().then((value) {
      if (value.token != null && value.token!.isNotEmpty) {
        Timer(Duration(seconds: 3), () => Get.offNamed(RoutesNames.homeScreen));
      } else {
        Timer(
          Duration(seconds: 3),
          () => Get.offNamed(RoutesNames.loginScreen),
        );
      }
    });
  }
}
