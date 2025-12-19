import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/home/presentation/screens/bottom_nav_screen.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';


class PaymentSuccessfullyScreen extends StatelessWidget {
  const PaymentSuccessfullyScreen(
      {super.key,
        });



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 106.h,),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 24.h, end: 24.w),
            child: SvgPicture.asset(
              fit: BoxFit.fill,
              ImagesPath.successfully,
              width: 290.w,
              height: 306.h,
            ),
          ),
          SizedBox(
            height: 24.h,
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 24.w, end: 24.w),
            child: Text(
              "تمت العملية بنجاح !",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff1F1F1F)),
            ),
          ),
          SizedBox(
            height: 12.h,

          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 40.w, end: 50.w),
            child: Text("طلبك سوف يصل قريبا في خلال 24 ساعة من تاكيده , شكرا لاستخدامك تطبيقنا !",
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .apply(fontSizeFactor: 1.sp, color: AppColors.color212121,heightFactor: 2,).copyWith(fontSize: 16,fontWeight: FontWeight.w400)),
          ),
          SizedBox(
            height: 32.h,
          ),
      Padding(
        padding: EdgeInsetsDirectional.only(start: 19.w, end: 19.w),
        child: CustomButton(
          width: MediaQuery.sizeOf(context).width,

          text: "اكمل التسوق",
          color: AppColors.primaryColor,
          onTap: () {
navigateTo(context, BottomNavScreen(currentIndex: null));


          },
        ),
      )
        ],
      ),
    );
  }
}
