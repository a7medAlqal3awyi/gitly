import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/cart/presentation/screens/payment_screen.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../controller/profile_cubit.dart';
import 'add_or_edit_address_screen.dart';

class DeliveryAddressScreen extends StatelessWidget {
  const DeliveryAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        leading: SizedBox(),
        title: "عنوان التوصيل",
        context: context,
      ),
      body: Padding(
        padding: EdgeInsets.all(18.0.w),
        child: BlocProvider(
          create: (context) => sl<ProfileCubit>()..getUserAddresses(),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  navigateAndReplacement(
                      context, AddOrEditAddressScreen(contentScreen: true,isCome: false,));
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
                          .copyWith(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  return state is GetUserAddressesLoadingState
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        )
                      : state is GetUserAddressesSuccessState &&
                              ProfileCubit.get(context).addresses.isEmpty
                          ? SizedBox()
                          : Expanded(
                            child: ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount:
                                    ProfileCubit.get(context).addresses.length,
                                itemBuilder: (context, index) {
                                  var data =
                                      ProfileCubit.get(context).addresses[index];
                                  var cubit = ProfileCubit.get(context);
                            
                                  return ItemAddress(
                                    isSelected: cubit.currentIndex == index,
                                    title: data.city!,
                                    subTitle:
                                        "${data.addressDetails} ${data.region}",
                                    onTap: () {
                                      // cubit.selectAddress(index,);
                                      navigateAndReplacement(
                                        context,
                                        AddOrEditAddressScreen(isCome: false,
                                          contentScreen: false,
                                          id: data.id,
                                          name: data.fullName,
                                          region: data.region,
                                          addressDetails: data.addressDetails,
                                          city: data.city,
                                          country: data.country,
                                          numberPhone: data.phoneNumber, orderSummary: null,
                                        ),
                                      );
                                    },
                                    onChanged: () {
                                      // cubit.selectAddress(index);
                                    },
                                  );
                                },
                              ),
                          );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
