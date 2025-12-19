import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/profile/presentation/controller/profile_cubit.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../domain/entites/order_entity.dart';
import '../screens/order_tracking_screen.dart';


class CustomOrder extends StatelessWidget {
  const CustomOrder({super.key,this.isCancel=false,this.isReorder=false, required this.orderEntity,  this.cubit});
final bool isCancel;
final bool isReorder;
 final OrderEntity ?orderEntity;
 final ProfileCubit ?cubit;
  @override
  Widget build(BuildContext context) {
    return Container(

      margin: EdgeInsetsDirectional.symmetric(vertical: 16.h),
      padding: EdgeInsetsDirectional.all(16.h),
      decoration: BoxDecoration(color:AppColors.colorFAFAFA,borderRadius: BorderRadius.circular(12.r),),
      child: Column( crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      orderEntity!.orderDate! ,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.blackColor,
                      )
                          .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: 10.w,),

                    Row(
                      children: [
                        Text(
                          ' ${orderEntity!.quantity} عناصر ',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.blackColor,
                          )
                              .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: 5.w,),
                        Icon(Icons.maximize_outlined,color:AppColors.blackColor),SizedBox(width: 5.w,),

                        Text(
                          '${orderEntity!.total.toString().split('.').first}   جنيه ',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.blackColor,
                          )
                              .copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                        ),



                      ],
                    ),
                  ],),
              ),


              GestureDetector(onTap: (){navigateTo(context, OrderTrackingScreen(orderId: orderEntity!.id!,));},
                child: Text("تعقب الطلب",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(
                    fontSizeFactor: 1.sp,
                    color: AppColors.colorB16668,
                  )
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),

              SizedBox(width: 10.w,)


            ],),
          SizedBox(height: 10.w,),

          SizedBox(height:60.h ,
            child: Row(
                        children: [
                          Expanded(
                            child: ListView.builder(scrollDirection: Axis.horizontal,
                              itemCount: orderEntity!.orderItemPhoto!.length>2?2:orderEntity!.orderItemPhoto!.length,
                              itemBuilder: (context,index){
                              return
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12.r),
                                        child:CustomCashedNetworkImage(    width: 50.w,
                                height: 50.h,
                                imageUrl:
                                orderEntity!.orderItemPhoto![index],
                                boxFit: BoxFit.fill,
                                )
                                      ),
                                    ),
                                  ],
                                ); },
                            ),
                          ),

                          orderEntity!.orderItemPhoto!.length>2?Icon(Icons.arrow_forward_ios,
                              size: 20, color: AppColors.primaryColor):SizedBox(),

            SizedBox(width: 30.w,),
                          if (isCancel)
                            CustomButton(

                              width:100.w ,isCancel: false,
                              onTap: () {
                                cubit!.cancelOrder(id: orderEntity!.id!);
                                cubit!.getAllOrders();

                              },
                              text: 'الغاء',
                              color: AppColors.redColor,
                            ),
                          if(isReorder)  CustomButton(width:100.w ,isCancel: false,
              onTap: ()async {


                         await   cubit!.reOrder(id: orderEntity!.id!);
              cubit!.getAllOrders();},
              text: ' اعادة الطلب',
              color: AppColors.primaryColor,
              )

                        ],
                      ),
          )

        ],
      ),






    );
  }
}
