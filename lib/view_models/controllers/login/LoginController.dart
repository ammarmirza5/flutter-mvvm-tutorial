import 'package:flutter/material.dart';
import 'package:flutter_getx/models/login/login_response_model.dart';
import 'package:flutter_getx/repository/login_repository.dart';
import 'package:flutter_getx/res/routes/routes_names.dart';
import 'package:flutter_getx/utils/utils.dart';
import 'package:flutter_getx/view_models/controllers/user_preferences/user_preference_model.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final _api = LoginRepository();
  UserPreferenceModel userPreferenceModel = UserPreferenceModel();

  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  final emailFocusNode = FocusNode().obs;
  final passwordFocusNode = FocusNode().obs;

  RxBool loading = false.obs;

  void loginApi() {
    loading.value = true;
    Map data = {
      "email": emailController.value.text,
      "password": passwordController.value.text,
    };
    _api
        .loginApi(data)
        .then((value) {
          loading.value = false;
          userPreferenceModel.saveUser(LoginResponseModel.fromJson(value)).then(
            (value) {
              Get.toNamed(RoutesNames.homeScreen);
              print("User Saved Successfully");
            },
          );
          Utils.snackBar("Login Successful", "Success");
        })
        .onError((error, stackTrace) {
          loading.value = false;
          Utils.snackBar("Error", error.toString());
        });
  }
}
