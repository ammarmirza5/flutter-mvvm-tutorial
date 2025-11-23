import 'package:flutter/material.dart';
import 'package:flutter_getx/res/components/round_button.dart';
import 'package:flutter_getx/view_models/controllers/login/LoginController.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text("Login Screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextFormField(
              controller: loginController.emailController.value,
              focusNode: loginController.emailFocusNode.value,
              decoration: InputDecoration(
                hintText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 40),
            TextFormField(
              controller: loginController.passwordController.value,
              focusNode: loginController.passwordFocusNode.value,
              decoration: InputDecoration(
                hintText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 80),
            Obx(
              () => RoundButton(
                width: 150,
                height: 40,
                title: "Login",
                loading: loginController.loading.value,
                onPress: () {
                  // print("Method Called");
                  loginController.loginApi();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
