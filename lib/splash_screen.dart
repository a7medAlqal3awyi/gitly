import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/utils/app_color.dart';
import 'core/utils/images_paths.dart';
import 'core/utils/shared _pref.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  //
  // Widget widget;
  // (onBoarding == false)
  // ? widget = const OnBoardingScreen()
  //     : (token == '')
  // ? widget = WelcomeScreen()
  //     : widget = BottomNavScreen(currentIndex: 0, );
  // @override
  // void initState() {
  //   super.initState();
  //   _navigateToNextScreen();
  // }

  // void _navigateToNextScreen() async {
  //   await Future.delayed(const Duration(seconds: 3));
  //
  //   // جلب القيم من SharedPreferences
  //
  //
  //   // طباعة التوكن للمراجعة
  //   print("Token: $token");
  //
  //   // استخدام ternary operator زي ما كنت كاتب
  //   Widget nextScreen = (token == '')
  //       ? OnBoardingScreen()
  //       : (fingerPrint == false)
  //       ? BottomNavScreen(currentIndex: 2)
  //       : EnterYourFingerprintScreen();
  //
  //   // التنقل إلى الشاشة المناسبة
  //   navigateTo(context, nextScreen);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColors.primaryColor,
      body: Column(
        children: [

          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 73.w,vertical: 270.h),
            child: Image.asset(
              "assets/images/logo.png",
              fit: BoxFit.fill,
              height: 200.h,
              width: 200.w,
            ),
          ),
        ],
      ),
    );
  }
}