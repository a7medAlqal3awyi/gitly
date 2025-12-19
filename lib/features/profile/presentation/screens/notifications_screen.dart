import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: CustomAppBar(
          leading: SizedBox(),

    title: "الاشعارات",
    context: context,
        ),body:Padding(
          padding:  EdgeInsets.all(18.0.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [


                Text(
            'اليوم',
            style: Theme.of(context)
                .textTheme
                .titleLarge!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            ).copyWith(fontWeight: FontWeight.bold,fontSize: 18)
                ),
                ItemNotifications(),Divider(thickness: 0.5, color: AppColors.colorB16668),
            ItemNotifications(),Divider(thickness: 0.5, color: AppColors.colorB16668)

          ],),
        ) ,);
  }
}
class ItemNotifications extends StatelessWidget {
  const ItemNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(15.0.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(90.r),
            child: CachedNetworkImage(
              width: 50.w,
              height: 50.h,
              imageUrl:
              "https://up.yimg.com/ib/th?id=OIP.IGNf7GuQaCqz_RPq5wCkPgHaLH&pid=Api&rs=1&c=1&qlt=95&w=78&h=118",
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: AppColors
                    .colorB2B2B2, // Assuming these are your app colors
                highlightColor: AppColors.greyColor.withOpacity(0.5),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(
                        14.r), // Assuming you use screenUtil
                  ),
                ),
              ),
              errorWidget: (context, url, error) =>
              const Icon(Icons.error),
            ),
          ),SizedBox(width: 10.w,),
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [    Text(
         'اروي محمد',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .apply(
           fontSizeFactor: 1.sp,
           color: AppColors.blackColor,
         ).copyWith(fontWeight: FontWeight.bold)
         ),SizedBox(height: 5.h,),
                SizedBox(width: 200.w,
                  child: Text(maxLines: 3,
                             'وصلتك الان صورة مطيوعة سبليمشن علي العنوان المسجل.......',
                             style: Theme.of(context)
                                 .textTheme
                                 .titleLarge!
                                 .apply(
                               fontSizeFactor: 1.sp,
                               color: AppColors.color919191,
                             )
                                 .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),SizedBox(height: 5.h,),
                Text(
         'منذ خمس دقائق',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .apply(
           fontSizeFactor: 1.sp,
           color: AppColors.colorB16668,
         )
             .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                ),],),

      Spacer(),
      Icon(Icons.close,color:AppColors.colorB16668,size: 25,)


      ],),
    );
  }
}
