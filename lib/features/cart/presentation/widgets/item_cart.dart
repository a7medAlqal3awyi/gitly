import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/cart_entity.dart';
import '../../../home/presentation/controller/home_cubit.dart';
import '../controller/cart_cubit.dart';
import 'order_summary_widget.dart';

class ItemCartWidget extends StatelessWidget {
  const ItemCartWidget({super.key, required this.itemCart, required this.cubit, required this.cartId});
  final ItemCart? itemCart;
  final  CartCubit ?cubit;
  final  String  cartId;

  @override
  Widget build(BuildContext context) {
    Color colorFromBackend(String colorString) {
      final colorValue = int.parse(colorString.replaceFirst('#', '0xff'));
      return Color(colorValue);
    }
    return Container(
      decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
                color: AppColors.colorAAAAAA,
                blurRadius: 1,
                spreadRadius: 0,
                offset: Offset(0.4, 1))
          ]),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child:CustomCashedNetworkImage(  width: 127.w,boxFit: BoxFit.fill,
              height: 158.h,
              imageUrl: itemCart?.imageUrl.toString() ?? "",)
          ),
          SizedBox(
            width: 10.w,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 8.h,
              ),
              Text(itemCart?.productName ?? "",
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.blackColor,
                      )
                      .copyWith(fontWeight: FontWeight.bold)),
              SizedBox(
                height: 10.h,
              ),
         Row(
                children: [
                  itemCart?.color==null? SizedBox():Text("اللون:",
                      style: Theme.of(context).textTheme.headlineSmall!.apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.color8F8996,
                          )),
                  itemCart?.color==null? SizedBox():   SizedBox(
                    width: 5.w,
                  ),
                  itemCart?.color==null? SizedBox():   Container(
                      margin: EdgeInsets.symmetric(horizontal: 6.w),
                      padding: EdgeInsets.all(10.h),
                      decoration: BoxDecoration(
    color:colorFromBackend( itemCart?.color??""),                        borderRadius: BorderRadiusDirectional.circular(8),
                        border: Border.all(
                          color: AppColors.blackColor,
                          width: 1,
                        ),
                      ),
                      ) ,


                  itemCart?.color==null? SizedBox():   SizedBox(
                    width: 20.w,
                  ),
                  itemCart?.size==null? SizedBox():   Text("الحجم:",
                      style: Theme.of(context).textTheme.headlineSmall!.apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.color8F8996,
                          )),
                  itemCart?.size==null? SizedBox():       SizedBox(
                    width: 5.w,
                  ),
                  itemCart?.size==null? SizedBox():    Text(
                    itemCart?.size ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.blackColor,
                        )
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 15),
                  )
                ],
              ),
              SizedBox(
                height: 14.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  GestureDetector(onTap:() {
    if (itemCart!.quantity !>=1) {
    cubit!.increaseItemInCart(cartId:cartId , itemId: itemCart?.id??"");
    cubit?.getCart();
    }
    },
                    child: Container(
                        margin: EdgeInsets.all(8.h),
                        padding: EdgeInsets.all(8.h),
                        child: Icon(
                          Icons.add,
                          color: AppColors.whiteColor,
                          size: 25.h,
                        ),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColors.primaryColor)),
                  ),
                  Text(
                    itemCart?.quantity.toString()??'',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.blackColor,
                        )
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                  GestureDetector(onTap: (){
                    if (itemCart!.quantity !>=
                        1) {
                      {
                        cubit!.decreaseItemInCart(cartId:cartId , itemId: itemCart?.id??"");
                        cubit?.getCart();
                      }
                    }
                  },
                    child: Container(
                        margin: EdgeInsets.all(8.h),
                        padding: EdgeInsets.only(
                            bottom: 10.h, right: 10.w, left: 10.w, top: 5.h),
                        child: Icon(
                          Icons.minimize_rounded,
                          color: AppColors.primaryColor,
                          size: 25.h,
                        ),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: AppColors.colorD1D1D1)),
                  )
                ],
              ),
              SizedBox(
                height: 14.h,
              ),
              Row(
                children: [
                  Text("السعر:",
                      style: Theme.of(context).textTheme.headlineSmall!.apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.color8F8996,
                          )),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(itemCart?.totalPrice.toString() ?? '',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.blackColor,
                          )
                          .copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
                  SizedBox(
                    width: 40.w,
                  ),
                  GestureDetector(onTap: ()async{
                    await  cubit?.deleteItemFromCart(cartId:cartId , itemId: itemCart?.id??"");

                    cubit?.getCart();
                  },
                    child: Text("حذف",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .apply(
                              fontSizeFactor: 1.sp,
                              color: AppColors.primaryColor,
                            )
                            .copyWith(fontWeight: FontWeight.bold, fontSize: 15)),
                  ),
                  SizedBox(
                    width: 10.w,
                  )
                ],
              ),
              SizedBox(
                height: 8.h,
              ),
            ],
          )
        ],
      ),
    );
  }
}
