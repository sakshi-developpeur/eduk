import 'package:flutter/material.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/screens/splash_screen/splash_controller.dart';

class SplashView extends BasePage<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}
