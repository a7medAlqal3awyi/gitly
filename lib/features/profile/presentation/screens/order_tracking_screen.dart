import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';
import 'package:giftly/features/profile/presentation/controller/profile_cubit.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../home/presentation/widgets/custom_product.dart';
import '../../../cart/presentation/widgets/order_summary_widget.dart';
import '../../domain/entites/order_details.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key, required this.orderId});
  final int orderId;
  @override
  Widget build(BuildContext context) {
    List<Color> colors = [
      AppColors.colorF7D7DA,
      AppColors.colorAEC9DC,
      AppColors.colorD3C6A4,
      AppColors.colorD1CCC6,
      AppColors.colorF7D7DA,
      AppColors.colorD3C6A4,
    ];

    return Scaffold(
      appBar: CustomAppBar(

        title: "تعقب الطلب",
        context: context,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: BlocProvider(
            create: (context) =>
                sl<ProfileCubit>()..getSpecificOrder(id: orderId),
            child: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                return state is GetSpecificOrderSuccessState
                    ? Column(
                        children: [
                          // Row(
                          //   children: [
                          //     CircleProcess(widget: Icon(Icons.check, size: 18, color: AppColors.whiteColor), isColored: true),
                          //     Container(height: 2.h, width: 120.w, color: AppColors.colorD7A49A),
                          //     CircleProcess(widget: Icon(Icons.circle, size: 14, color: AppColors.primaryColor), isColored: false,isBorder:true),
                          //     Container(height: 2.h, width: 120.w, color: Color(0xffD1D5DB)),
                          //     CircleProcess(widget: SizedBox(), isColored: false),
                          //   ],
                          // ),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text("تم التاكيد", style: Theme.of(context).textTheme.headlineSmall),
                          //     Text("تم التنفيذ", style: Theme.of(context).textTheme.headlineSmall),
                          //     Text("تم التوصيل", style: Theme.of(context).textTheme.headlineSmall),
                          //   ],
                          // ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("عدد العناصر",
                                  style:
                                      Theme.of(context).textTheme.titleSmall),
                              Text(
                                  "${state.orderDetailsEntity.quantity}  عناصر ",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                          color: AppColors.primaryColor)),
                            ],
                          ),
                          SizedBox(height: 50.h),
                          GridView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount:
                                state.orderDetailsEntity.orderItems!.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.8,
                              mainAxisSpacing: 41,
                              crossAxisSpacing: 10,
                            ),
                            itemBuilder: (context, index) {
                              var element =
                                  state.orderDetailsEntity!.orderItems![index];
                              var data = ProductEntity(
                                  id: element.id,
                                  isFavorite: null,
                                  isActive: null,
                                  description: element.description,
                                  colors: null,
                                  name: element.name,
                                  totalPrice: element.totalPrice,
                                  priceAfterSale: element.priceAfterSale,
                                  photoUrl: element.photoUrl,
                                  avgRating: null);

                              return CustomProduct(
                                isFavorite: true,
                                isFavoriteScreen: false,
                                color: colors[index % colors.length],
                                isTracking: false,
                                productEntity: data,
                              );
                            },
                          ),
                          SizedBox(height: 31.h),

                          Container(
                              width: MediaQuery.sizeOf(context).width,
                              padding: EdgeInsetsDirectional.all(10.h),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  color: AppColors.whiteColor,
                                  border: Border.all(
                                      color: AppColors.colorD7A49A,
                                      width: 1.5.w)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('العنوان',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge!
                                          .apply(
                                            fontSizeFactor: 1.sp,
                                            color: AppColors.blackColor,
                                          )
                                          .copyWith(
                                              fontWeight: FontWeight.bold)),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Text(
                                    "${state.orderDetailsEntity.shippingAddress!.country}       "
                                    "${state.orderDetailsEntity.shippingAddress!.city}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .apply(
                                          fontSizeFactor: 1.sp,
                                          color: AppColors.color919191,
                                        )
                                        .copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  Text(
                                    "${state.orderDetailsEntity.shippingAddress!.addressDetails}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .apply(
                                          fontSizeFactor: 1.sp,
                                          color: AppColors.color919191,
                                        )
                                        .copyWith(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                  ),
                                ],
                              )),
                          SizedBox(height: 25.h),

                          OrderSummaryWidget(
                            orderSummary: state.orderDetailsEntity.orderSummary,
                            isTracking: false,
                            cartId: '',
                          ),
                        ],
                      )
                    : Center(
                        child: CircularProgressIndicator(
                            color: AppColors.primaryColor),
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class CircleProcess extends StatelessWidget {
  const CircleProcess(
      {super.key,
      required this.widget,
      this.isColored = false,
      this.isBorder = false});

  final Widget widget;
  final bool isColored;
  final bool isBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(2.h),
      child: Center(child: widget),
      width: 25.w,
      height: 25.h,
      decoration: BoxDecoration(
        border: Border.all(
            width: 1.7.w,
            color: isBorder ? AppColors.primaryColor : Color(0xffD1D5DB)),
        shape: BoxShape.circle,
        color: isColored ? AppColors.primaryColor : AppColors.whiteColor,
      ),
    );
  }
}
