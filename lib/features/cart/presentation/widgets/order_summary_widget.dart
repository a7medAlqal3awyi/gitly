import'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/cart/presentation/screens/payment_screen.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/cart_entity.dart';
class OrderSummaryWidget extends StatelessWidget {
  const OrderSummaryWidget({super.key,this.isTracking=true, this.orderSummary, required this.cartId});
final bool  isTracking;
final OrderSummary  ?orderSummary;
  final String cartId;


  @override
  Widget build(BuildContext context) {
    return         Container(width: MediaQuery.sizeOf(context).width,padding: EdgeInsetsDirectional.symmetric(horizontal: 24.w),
        decoration: BoxDecoration(color: AppColors.whiteColor,borderRadius: BorderRadius.circular(20.r),

            boxShadow: [BoxShadow(
                color: AppColors.colorAAAAAA,blurRadius: 1,spreadRadius: 0,offset: Offset(0.4, 1)    )]
        ),

        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 14.h,),
            Text(" ملخص الطلبات ",
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.blackColor,
                ).copyWith(fontWeight: FontWeight.bold)
            ),
            ItemRow(title: "العناصر", value: "${orderSummary?.totalItems.toString()??""}عناصر"),
            ItemRow(title: "السعر الكلي", value: "${orderSummary?.totalPriceBeforeDiscount.toString()??""}جنيه"),
            ItemRow(title: "السعر بعد التخفيض", value: "${orderSummary?.totalPriceAfterDiscount.toString()??""}جنيه",isColor: false,),
            SizedBox(height: 10.h,),

            Divider(thickness: 0.5, color: AppColors.colorF7D7DA),
            SizedBox(height: 10.h,),
            Row(children: [
              Text("الكل",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .apply(
                    fontSizeFactor: 1.sp,
                    color: AppColors.blackColor,
                  ).copyWith(fontSize: 16,fontWeight: FontWeight.bold)
              ),Spacer(),
              Text("${orderSummary?.finalTotal.toString()??""}جنيه",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .apply(
                    fontSizeFactor: 1.sp,
                    color: AppColors.blackColor,
                  ).copyWith(fontSize: 15,fontWeight: FontWeight.w500)
              ),

            ],),
            SizedBox(height: 40.h,),
            isTracking?    CustomButton(
              width: MediaQuery.sizeOf(context).width,

              text: "الدفع",
              color: AppColors.primaryColor,
              onTap: () {

                navigateTo(context,PaymentScreen(orderSummary:orderSummary!,cartId: cartId,));
              },
            ):SizedBox(),
            SizedBox(height: 20.h,),

          ],)








    );

  }
}
class ItemRow extends StatelessWidget {
  const ItemRow({super.key, required this.title, required this.value,this.isColor=true});
  final String title;
  final String value;
  final bool isColor;
  @override
  Widget build(BuildContext context) {
    return             Padding(
      padding: EdgeInsetsDirectional.only(top:14.h ),
      child: Row(children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(
              fontSizeFactor: 1.sp,
              color: isColor?AppColors.blackColor:AppColors.primaryColor,
            ).copyWith(fontSize: 15,fontWeight: FontWeight.w500)
        ),Spacer(),
        Text(value,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            ).copyWith(fontSize: 15,fontWeight: FontWeight.w500)
        ),

      ],),
    )
    ;
  }
}
