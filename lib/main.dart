import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:task8/forget_password_screen.dart';
import 'package:task8/home_screen.dart';
import 'package:task8/login_screen.dart';
import 'package:task8/sigunp_screen.dart';
import 'package:task8/splach_screen.dart';
import 'package:task8/thank_you_screen.dart';

void main() {
  runApp(GetMaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/splash', // 👈 Start from splash screen
    getPages: [
      GetPage(name: '/splash', page: () => const SplashScreen()), // 👈 Add this
      GetPage(name: '/login', page: () => LoginScreen()),
      GetPage(name: '/signup', page: () => SignupScreen()),
      GetPage(name: '/thankyou', page: () => ThankYouScreen()),
      GetPage(name: '/home', page: () => HomeScreen()),
      GetPage(name: '/forgot', page: () => ForgotPasswordScreen()),
    ],
  ));
}
