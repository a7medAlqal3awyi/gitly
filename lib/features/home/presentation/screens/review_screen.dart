import'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/images_paths.dart';
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: CustomAppBar(
        title: "اترك تقييم",
        leading: SizedBox(),
    context: context,
    ),body: Column(

      crossAxisAlignment: CrossAxisAlignment.center,
      children:
    [

Padding(
  padding: EdgeInsetsDirectional.only(top:90.h,start:25.w,end:25.w),
  child: SvgPicture.asset(ImagesPath.OnlineReview,fit: BoxFit.none,),
),SizedBox(height: 29.h,),
      Padding(
        padding: EdgeInsets.all(12.0.w),
        child:

        CustomButton(isColor:false,
          width: MediaQuery.sizeOf(context).width,
          text: "اكتب تقييم ",
          color: AppColors.whiteColor,
          onTap: () {
          },
        ),
      ),
    ],),);
  }
}
