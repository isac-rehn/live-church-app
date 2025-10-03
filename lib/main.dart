import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:live_curch_app/sign_in_screen.dart';
import 'package:live_curch_app/splash_screen.dart';
import 'package:live_curch_app/view/screens/bottom_nav_bar.dart';
import 'package:live_curch_app/view/screens/calender_screen.dart';
import 'package:live_curch_app/view/screens/fifth_screen.dart';
import 'package:live_curch_app/view/screens/first_screen.dart';
import 'package:live_curch_app/view/screens/forth_screen.dart';
import 'package:live_curch_app/view/screens/homescreen.dart';
import 'package:live_curch_app/view/screens/library_sreen.dart';
import 'package:live_curch_app/view/screens/liturgy_screen.dart';
import 'package:live_curch_app/view/screens/onboarding_screen.dart';
import 'package:live_curch_app/view/screens/onboarding_screen2.dart';
import 'package:live_curch_app/view/screens/profile_screen.dart';
import 'package:live_curch_app/view/screens/second_screen.dart';
import 'package:live_curch_app/view/screens/subscription_screen.dart';
import 'package:live_curch_app/view/screens/third_screen.dart';
import 'package:live_curch_app/view/screens/tutorial_screen_1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: SplashScreen());
  }
}
