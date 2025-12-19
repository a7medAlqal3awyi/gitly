import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/cart/presentation/controller/cart_cubit.dart';
import 'package:giftly/features/cart/presentation/screens/payment_screen.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/theme/light_theme.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../../../cart/domain/entites/cart_entity.dart';
import '../../../home/presentation/screens/bottom_nav_screen.dart';
import '../controller/profile_cubit.dart';
import 'delivery_address_screen.dart';

class AddOrEditAddressScreen extends StatefulWidget {
  const AddOrEditAddressScreen({super.key, required this.contentScreen, this.id, this.name, this.city, this.country, this.region, this.numberPhone, this.addressDetails, required this.isCome, this.cartId,  this.orderSummary});
  final bool contentScreen;
  final int  ?id;
  final String ?name;
  final String ?city;
  final String? country;
  final String? cartId;
  final String  ?region;
  final String ?numberPhone;
  final String ?addressDetails;
 final  bool isCome;
final OrderSummary   ?orderSummary;
  @override
  State<AddOrEditAddressScreen> createState() => _AddOrEditAddressScreenState();
}

class _AddOrEditAddressScreenState extends State<AddOrEditAddressScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController numberPhoneController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  TextEditingController addressDetailsController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  int ?selectedCityId;
  @override
  void initState() {
    super.initState();
    nameController.text =  (widget.contentScreen ? "":widget.name)!;
    numberPhoneController.text =  (widget.contentScreen ? "":widget.numberPhone)!;
    countryController.text =  (widget.contentScreen ? "":widget.country)!;
    cityController.text =  (widget.contentScreen ? "":widget.city)!;
    regionController.text =  (widget.contentScreen ? "":widget.region)!;
    addressDetailsController.text =  (widget.contentScreen ? "":widget.addressDetails)??"";

  }
  @override
  void dispose() {
    countryController.dispose();
    regionController.dispose();
    cityController.dispose();
    numberPhoneController.dispose();
    nameController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        isBackgroundColor: true,
        title: widget.contentScreen ? "اضافة العنوان" : "تعديل العنوان",
        leading: SizedBox(),
        context: context,
      ),
      body: Padding(
        padding: EdgeInsetsDirectional.only(start: 17.w, end: 17.w),
        child: Form(
          key: formkey,
          child: ListView(
            children: [
              SizedBox(
                height: 45.h,
              ),
              CustomEdit(widget: SizedBox(),
                  title: "الاسم ",
                  controller: nameController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 17.h,
              ),
              CustomEdit(widget: SizedBox(),
                  title: "رقم الهاتف ",
                  controller: numberPhoneController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 17.h,
              ),
              CustomEdit(
                  title: "الدولة ",
                  isShowArrow: false,
                  controller: countryController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 17.h,
              ),
              CustomEdit(widget: BlocProvider(
                create: (context) => sl<CartCubit>()..getAllShippingCost(),
                child: BlocBuilder<CartCubit, CartState>(
                  builder: (context, state) {
                    var cartCubit = CartCubit.get(context);

                    return DropdownButton<String>(
                      borderRadius: BorderRadius.circular(20.r),
                      icon: Icon(
                        Icons.keyboard_arrow_down_outlined,
                        size: 25.r,
                        color: AppColors.blackColor,
                      ),
                      dropdownColor: Colors.white,
                      underline: const SizedBox(),
                      onChanged: (newValue) {

                        if (newValue != null) {
                          var selectedCity = cartCubit.ShippingCosts.firstWhere(
                                (city) => city.city == newValue,



                          );

                          if (selectedCity != null) {
                            // Update state in the Bloc or locally
                            cartCubit.setSelectedCity(selectedCity.id!, selectedCity.city!);
                          }
                          setState(() {
                            selectedCityId=selectedCity.id;
                            cityController.text=selectedCity.city!;
                          });
                        }
                      },
                      items: cartCubit.ShippingCosts.map((city) {
                        return DropdownMenuItem<String>(
                          value: city.city,
                          child: Padding(
                            padding: EdgeInsets.all(8.0.r),
                            child: Row(
                              children: [
                                Text(
                                  city.city ?? "",
                                  style: lightTheme.textTheme.labelMedium!.apply(
                                    fontSizeFactor: 1.sp,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),

                  title: "المدينة ",
                  controller: cityController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 17.h,
              ),
              CustomEdit(
                  title: "المنطقة ",
                  isShowArrow: false,
                  controller: regionController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 17.h,
              ),
              CustomEdit(
                  title: "المنطقة بالتفصيل  ",
                  isShowArrow: false,
                  controller: addressDetailsController,
                  contentScreen: widget.contentScreen),
              SizedBox(
                height: 60.h,
              ),
              BlocProvider(
                create: (context) => sl<ProfileCubit>(),
                child: BlocConsumer<ProfileCubit, ProfileState>(
                  listener: (context, state) {
                    if (state is AddAddressSuccessState) {
                      flutterToast(
                          context: context,
                          message: "تم  اضافة العنوان بنجاح",
                          success: true);
                      navigateAndReplacement(context,widget.isCome? PaymentScreen(orderSummary: widget.orderSummary!,   cartId: widget.cartId??"",):DeliveryAddressScreen());
                    }
                    if (state is AddAddressErrorState) {
                      flutterToast(
                          context: context,
                          message: state.errorMessage,
                          success: false);
                    }

                    if (state is EditAddressSuccessState) {
                      flutterToast(
                          context: context,
                          message: "تم  تعديل العنوان بنجاح",
                          success: true);
                      navigateAndReplacement(context,widget.isCome? PaymentScreen(orderSummary: widget.orderSummary!, cartId: widget.cartId??""):DeliveryAddressScreen());
                    }
                    if (state is EditAddressErrorState) {
                      flutterToast(
                          context: context,
                          message: state.errorMessage,
                          success: false);
                    }







                    // TODO: implement listener
                  },
                  builder: (context, state) {
                    return CustomButton(
                      isLoading: state is AddAddressLoadingState||state is EditAddressLoadingState ? false : true,
                      width: MediaQuery.sizeOf(context).width,
                      text: "حفظ العنوان",
                      color: AppColors.primaryColor,
                      onTap: () {

                        if (formkey.currentState!.validate()) {
                          widget.contentScreen ?  ProfileCubit.get(context).addAddress(
                            city: cityController.text,
                            country: countryController.text,
                            fullName: nameController.text,
                            phoneNumber: numberPhoneController.text,
                            region: regionController.text,
                            addressDetails: addressDetailsController.text, cityId: selectedCityId!,
                          ):ProfileCubit.get(context).editAddress(id: widget.id!,cityId: selectedCityId!,
                            city: cityController.text,
                            country: countryController.text,
                            fullName: nameController.text,
                            phoneNumber: numberPhoneController.text,
                            region: regionController.text,
                            addressDetails: addressDetailsController.text,
                          );;
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomEdit extends StatelessWidget {
  const CustomEdit(
      {super.key,
      required this.title,
      this.isShowArrow = true,
      required this.controller,
      required this.contentScreen, this.widget});
  final String title;
  final bool isShowArrow;
  final bool contentScreen;
final Widget ?widget;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.r),
      decoration: BoxDecoration(
          color: AppColors.colorF7F7F9,
          borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(
                        fontSizeFactor: 1.sp,
                        color: AppColors.colorB16668,
                      )
                      .copyWith(fontWeight: FontWeight.w400)),
              SizedBox(
                width: 160.w,
                child: CustomTextFormField(
                  controller: controller,
                  fillColor: AppColors.colorF7F7F9,
                  borderColor: AppColors.colorF7F7F9,
                  obscureText: false,
                  type: TextInputType.text,
                  validator: contentScreen
                      ? (value) {
                          if (value!.isEmpty) {
                            return AppString.fieldCannotEmpty;
                          }
                          return null;
                        }
                      : (n) {
                          return null;
                        },
                ),
              ),
            ],
          ),
          isShowArrow
              ? widget!
              : SizedBox()
        ],
      ),
    );
  }
}
