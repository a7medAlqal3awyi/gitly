import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../profile/presentation/controller/profile_cubit.dart';
import '../../domain/entites/cart_entity.dart';
import '../controller/cart_cubit.dart';
import '../widgets/order_summary_widget.dart';
import '../widgets/payment_method_widget.dart';
import '../../../profile/presentation/screens/add_or_edit_address_screen.dart';
import 'confirm_payment_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.cartId, required this.orderSummary});
  final String cartId;
  final OrderSummary orderSummary;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
   int? addressId;
   int ?shippingCostId;

    ProfileCubit ?cubit;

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
        create: (context) => sl<ProfileCubit>()..getUserAddresses(),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            return BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                return  ListView(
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
                GestureDetector(
                  onTap: () {
                    navigateAndReplacement(
                        context,
                        AddOrEditAddressScreen(                            orderSummary: widget.orderSummary,

                            cartId: widget.cartId,
                            isCome: true, contentScreen: true));
                  },
                  child: Row(
                    children: [
                      SizedBox(width: 10.w),
                      Icon(Icons.add, color: AppColors.colorB16668),
                      Text(
                        "اضافة عنوان",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .apply(
                              fontSizeFactor: 1.sp,
                              color: AppColors.colorB16668,
                            )
                            .copyWith(
                                fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                state is GetUserAddressesLoadingState
                    ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                )
                    : state is GetUserAddressesSuccessState &&
                    ProfileCubit.get(context).addresses.isEmpty
                    ? SizedBox()
                    :     ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: ProfileCubit.get(context).addresses.length,
                  itemBuilder: (context, index) {
                    var cubit = ProfileCubit.get(context);
                    var data = cubit.addresses[index];

                    if (cubit.currentIndex == null && cubit.addresses.isNotEmpty) {
                      cubit.currentIndex = 0;
                      addressId = cubit.addresses.first.id;
                      shippingCostId = cubit.addresses.first.cityId;
                    }

                    return ItemAddress(onTap1:(){

                      navigateAndReplacement(
                          context,
                          AddOrEditAddressScreen(
                            orderSummary: widget.orderSummary,
                          cartId: widget.cartId,

                          contentScreen: false, id: data.id,isCome:true,
                          name: data.fullName,
                          region: data.region,
                          addressDetails: data.addressDetails,
                          city: data.city,
                          country: data.country,
                          numberPhone: data.phoneNumber,


                          )  );} ,
                      isSelected: cubit.currentIndex == index,
                      title: data.city!,
                      subTitle: "${data.addressDetails} ${data.region}",
                      onTap: () {
                        setState(() {
                          cubit.currentIndex = index;
                          addressId = data.id!;
                          shippingCostId = data.cityId!;
                        });
                        cubit.selectAddress(index);
                      },
                      onChanged: () {
                        setState(() {
                          cubit.currentIndex = index;
                          addressId = data.id!;
                          shippingCostId = data.cityId!;
                        });
                        cubit.selectAddress(index);
                      },

                    );
                  },
                ),
                SizedBox(height: 20.h,),

                OrderSummaryWidget(cartId: widget.cartId,isTracking:false,orderSummary:widget.orderSummary ,),
             SizedBox(height: 50.h,),
             BlocProvider(
  create: (context) => sl<CartCubit>(),
  child: BlocConsumer<CartCubit, CartState>(
    listener: (context, state){
if(state is ChooseShippingCartSuccessState )
{
 navigateAndReplacement(context, ConfirmPaymentScreen(cartEntity: state.chooseShippingCarts,addressId:addressId!,shippingId: shippingCostId!,)) ;
}

    },
  builder: (context, state) {
    return CustomButton(
                  width: MediaQuery.sizeOf(context).width,

                  text: "الدفع",
                  color: AppColors.primaryColor,
                  onTap: () {
                    if(ProfileCubit.get(context).addresses.length==0){
                      flutterToast(context: context, message: "من فضلك ادخل عنوانك", success:false);
                    }
                    else {
                      CartCubit.get(context).chooseShippingCart(
                          cartId: widget.cartId, shippingId: shippingCostId!);
                    }
                  },
                );
  },
),
),

                SizedBox(height: 20.h),
              ],
            );
  },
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
    required this.onTap, this.onTap1,
  });

  final bool isSelected;
  final bool isDelivery;
  final String title;
  final String subTitle;
  final String subTitle1;
  final VoidCallback onChanged;
  final void Function()? onTap;
  final void Function()? onTap1;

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
            GestureDetector(
              onTap: onTap1,
              child: SvgPicture.asset(
                ImagesPath.edit,
                height: 24.h,
                width: 24.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
