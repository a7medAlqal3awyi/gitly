import "package:cached_network_image/cached_network_image.dart";
import"package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:shimmer/shimmer.dart";

import "../../../../core/utils/app_color.dart";
import "../../../../core/utils/component_in_general.dart";
class MerchantInfo extends StatelessWidget {
  const MerchantInfo({super.key, required this.title, required this.number});
  final String title;
  final String number;
  @override
  Widget build(BuildContext context) {
    return             Container(
width: 105.w,
      padding: EdgeInsetsDirectional.only(top:10.h,bottom: 10.h,start:24 .w,end:24.w),
      decoration: BoxDecoration(color:AppColors.colorF2F0F0,borderRadius: BorderRadius.circular(5.r)),

      child: Column(children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )
                .copyWith(fontWeight: FontWeight.w700, height: 0.5)),

        SizedBox(height: 20.h,),
        Text(number,
            style: Theme.of(context)
                .textTheme
                .displaySmall!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.primaryColor,
            )
                .copyWith(fontWeight: FontWeight.w600, height: 0.5)),



      ],),)
    ;
  }
}
