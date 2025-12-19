import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/home/presentation/screens/products_details_screen.dart';

import '../../../../core/theme/light_theme.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entites/cart_entity.dart';
class CartDetailsScreen extends StatelessWidget {
  const CartDetailsScreen({super.key, required this.itemCart});
  final ItemCart itemCart;
  @override
  Widget build(BuildContext context) {
    Color colorFromBackend(String colorString) {
      final colorValue = int.parse(colorString.replaceFirst('#', '0xff'));
      return Color(colorValue);
    }
    return Scaffold(appBar: CustomAppBar(
      title: "تفاصيل عربة التسوق",
      context: context,
    ),body:  Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 25.w),child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(itemCart.productName!,
        style:    Theme.of(context).textTheme.bodyMedium!.apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )),
    SizedBox(height: 30.h,),
    ClipRRect(
    borderRadius: BorderRadius.circular(12.r),
        child:CustomCashedNetworkImage(  width: 350.w,boxFit: BoxFit.fill,
          height: 158.h,
          imageUrl: itemCart?.imageUrl.toString() ?? "",)
    ),
        SizedBox(height: 30.h,),

       if(  itemCart!.photos!.isNotEmpty) Text("الصور المطلوبة",
            style:    Theme.of(context).textTheme.bodyMedium!.apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )),SizedBox(height: 24.h,),

        itemCart!.photos!.isNotEmpty?  SizedBox(height:100.h ,
          child: Row(
            children: [
              Expanded(
                child: ListView.builder(scrollDirection: Axis.horizontal,
                  itemCount: itemCart!.photos!.length,
                  itemBuilder: (context,index){
                    return
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child:CustomCashedNetworkImage(    width: 100.w,
                                  height: 100.h,
                                  imageUrl:
                                  itemCart!.photos![index],
                                  boxFit: BoxFit.fill,
                                )
                            ),
                          ),
                        ],
                      ); },
                ),
              ),




            ],
          ),

        ):SizedBox(),

        SizedBox(height: 24.h,),

        if(itemCart.filePdf!=null )  Column(
          children: [
            Row(
              children: [
                Text("الملف المطلوب",
                    style:    Theme.of(context).textTheme.bodyMedium!.apply(
                      fontSizeFactor: 1.sp,
                      color: AppColors.blackColor,
                    )),
              ],
            ),SizedBox(height: 24.h,),

      InkWell(
        onTap: () async {
          final url = itemCart.filePdf;
          if (url != null && url.isNotEmpty) {
            final uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            } else {
              print("Could not launch $uri");
            }
          } else {
            print("Invalid URL: $url");
          }
        },
        child: Row(
          children: [
            Icon(
              Icons.insert_drive_file,
              color: AppColors.blackColor,
              size: 24.r,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                extractFileName(itemCart.filePdf!),
                style: lightTheme.textTheme.headlineSmall!
                    .apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.blackColor,
                )
                    .copyWith(
                  fontWeight: FontWeight.w700,
                  decoration: TextDecoration.underline,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      )
          ],
        ),







SizedBox(height: 24.h,),
   if(itemCart.size!=null)     Row(
          children: [
            Text("الحجم المطلوب",
                style:    Theme.of(context).textTheme.bodyMedium!.apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.blackColor,
                )), SizedBox(width: 30.w,), Text(itemCart.size!,
                style:    Theme.of(context).textTheme.bodyMedium!.apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.blackColor,
                )),
          ],
        ),




        SizedBox(height: 24.h,),


        if(itemCart.color!=null)    Row(children: [
          Text("اللون:",
          style:    Theme.of(context).textTheme.bodyMedium!.apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              )),
          Container(
          margin: EdgeInsets.symmetric(horizontal: 6.w),
          padding: EdgeInsets.all(10.h),
          decoration: BoxDecoration(
            color:colorFromBackend( itemCart?.color??""),                        borderRadius: BorderRadiusDirectional.circular(8),
            border: Border.all(
              color: AppColors.blackColor,
              width: 1,
            ),
          ),
        )],)


    ],),
    )
      ,);
  }
}
