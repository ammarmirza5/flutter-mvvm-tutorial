import 'package:flutter/material.dart';
import 'package:flutter_getx/res/components/internet_exception_widget.dart';
import 'package:flutter_getx/res/components/round_button.dart';
import 'package:flutter_getx/utils/utils.dart';
import 'package:flutter_getx/view_models/services/splash_services.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  SplashServices splashScreen = SplashServices();

  @override
  void initState() {
    super.initState();
    splashScreen.isLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(child: Text("Welcome Back", textAlign: TextAlign.center)),
    );
  }
}
