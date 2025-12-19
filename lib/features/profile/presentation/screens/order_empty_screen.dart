import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/home/presentation/screens/bottom_nav_screen.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';


class OrderEmptyScreen extends StatelessWidget {
  const OrderEmptyScreen(
      {
        super.key, required this.title,
      });

final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 200.h,),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 24.h, end: 24.w),
            child: SvgPicture.asset(
              fit: BoxFit.fill,
              ImagesPath.cartEmpty,
              width: 48.w,
              height: 48.h,
            ),
          ),
          SizedBox(
            height: 24.h,
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: 24.w, end: 24.w),
            child: Text(
              "لا توجد طلبات ${title}",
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
