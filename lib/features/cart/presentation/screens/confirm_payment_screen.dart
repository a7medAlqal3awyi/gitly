import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/cart/presentation/screens/payment_successfully_screen.dart';
import 'package:giftly/features/home/presentation/screens/bottom_nav_screen.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../profile/presentation/controller/profile_cubit.dart';
import '../../domain/entites/cart_entity.dart';
import '../controller/cart_cubit.dart';
import '../widgets/order_summary_widget.dart';
import '../widgets/payment_method_widget.dart';
import '../../../profile/presentation/screens/add_or_edit_address_screen.dart';

class ConfirmPaymentScreen extends StatelessWidget {
  const ConfirmPaymentScreen(
      {super.key, required this.cartEntity, required this.addressId, required this.shippingId});
  final CartEntity cartEntity;
  final int addressId;
  final int shippingId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorFBFBFB,
      appBar: CustomAppBar(
        isBackgroundColor: true,
        title: "الدفع",
        leading: SizedBox(),
        context: context,
      ),
      body: BlocProvider(
        create: (context) => sl<ProfileCubit>()..getAddress(id: addressId),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return ListView(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              children: [
                Text("التوصيل الي ",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.blackColor,
                        )
                        .copyWith(fontWeight: FontWeight.bold, fontSize: 20)),
                SizedBox(height: 10.h),
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    return state is GetAddressLoadingState
                        ? Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ),
                          )
                        : state is GetAddressSuccessState
                            ? ItemAddress(isShow: false,
                                isSelected: true,
                                title: ProfileCubit.get(context)
                                    .addressEntity!
                                    .city!,
                                subTitle: "${ProfileCubit.get(context).addressEntity!.addressDetails} ${ProfileCubit.get(context).addressEntity!.region}",
                                onTap: () {},
                                onChanged: () {},
                              )
                            : SizedBox();
                  },
                ),                PaymentMethodWidget(),

                SizedBox(height: 10.h,),
                OrderSummaryWidget(orderSummary:cartEntity.orderSummary,
                  cartId: cartEntity.id!,isTracking: false,
                ),
                SizedBox(height: 20.h),
                BlocProvider(
                  create: (context) => sl<CartCubit>(),
                  child: BlocConsumer<CartCubit, CartState>(
                    listener: (context, state){
                      if(state is CreateOrderSuccessState )
                      {
                        navigateAndRemove(context, PaymentSuccessfullyScreen());
                      }

                    },
                    builder: (context, state) {
                      return CustomButton(
                        width: MediaQuery.sizeOf(context).width,

                        text: "الدفع",
                        color: AppColors.primaryColor,
                        onTap: () {

                            CartCubit.get(context).createOrder(
                                cartId:cartEntity.id!, shippingId: shippingId, addressId: addressId);

                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: 20.h),

              ],
            );
          },
        ),
      ),
    );
  }
}

class ItemAddress extends StatelessWidget {
  const ItemAddress({
    super.key,
    required this.isSelected,
    required this.title,
    required this.onChanged,
    required this.subTitle,
    this.subTitle1 = '',
    this.isDelivery = false,
    required this.onTap,  this.isShow=true,
  });

  final bool isSelected;
  final bool isDelivery;
  final bool isShow;
  final String title;
  final String subTitle;
  final String subTitle1;
  final VoidCallback onChanged;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // Handle on tap to select item
      child: Container(
        padding: EdgeInsetsDirectional.all(27.r),
        margin: EdgeInsetsDirectional.symmetric(vertical: 5.h),
        decoration: BoxDecoration(
          color: isDelivery ? AppColors.colorF7F7F9 : AppColors.colorF7D7DA,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Row(
          children: [
            Radio(
              value: true,
              groupValue: isSelected,
              onChanged: (value) {
                onChanged(); // Calls the function to select the radio button
              },
              activeColor: AppColors.colorB16668, // Your preferred color
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.blackColor,
                      )
                      .copyWith(fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 10),
                if (isDelivery)
                  Text(
                    subTitle1,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.color929EAE,
                        )
                        .copyWith(fontSize: 13, fontWeight: FontWeight.w400),
                  ),
                SizedBox(height: 10),
                Text(
                  subTitle,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.color929EAE,
                      )
                      .copyWith(fontSize: 13, fontWeight: FontWeight.w400),
                ),
              ],
            ),
            Spacer(),
            isShow?          GestureDetector(
              onTap: onTap,
              child: SvgPicture.asset(
                ImagesPath.edit,
                height: 24.h,
                width: 24.w,
              ),
            ):SizedBox(),
          ],
        ),
      ),
    );
  }
}
