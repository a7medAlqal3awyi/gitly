import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/authentication/presentation/screens/login_screen.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../home/presentation/screens/bottom_nav_screen.dart';
import 'login_with_facebook_or_google_widget.dart';
class WelcomeBody extends StatelessWidget {
  const WelcomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 120.h,
        ),
        Text(
          "اهلا بك في",
          style: Theme.of(context).textTheme.bodyMedium!.apply(
            fontSizeFactor: 1.sp,
            color: AppColors.blackColor,
          ),
        ),
        SizedBox(
          height: 32.h,
        ),
        Image.asset(ImagesPath.logo,
            height: 200.h, width: 200.w, fit: BoxFit.fill),
        SizedBox(
          height: 50.h,
        ),
        CustomButton(width: MediaQuery.sizeOf(context).width,
          onTap: () {navigateTo(context, BottomNavScreen(currentIndex: 0,));},

          text: 'الدخول كضيف',
          color: AppColors.primaryColor,
        ),
        SizedBox(
          height: 16.h,
        ),
        CustomButton(width: MediaQuery.sizeOf(context).width,
          onTap: () {navigateTo(context, LoginScreen());},
          isColor: false,
          text: 'تسجيل الدخول',
          color: AppColors.whiteColor,
        ),
        SizedBox(
          height: 33.h,
        ),
        LoginWithFacebookOrGoogle(isCircle: true,)
      ],
    );
  }
}
