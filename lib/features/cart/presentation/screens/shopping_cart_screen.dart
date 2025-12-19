import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/cart/presentation/screens/shopping_cart_empty_screen.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../controller/cart_cubit.dart';
import '../widgets/item_cart.dart';
import '../widgets/order_summary_widget.dart';
import 'cart_details_screen.dart';

class ShoppingCartScreen extends StatelessWidget {
  const ShoppingCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.colorFBFBFB,
        appBar: CustomAppBar(
          isBackgroundColor: true,
          title: "عربة التسوق",
          leading: SizedBox(),
          actions: SizedBox(),
          context: context,
        ),
        body: BlocProvider(
          create: (context) => sl<CartCubit>()..getCart(),
          child: BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              if (state is GetCartSuccessState) {
                return state.cartEntity.items == null
                    ? ShoppingCartEmptyScreen()
                    : Column(
                        children: [
                          Expanded(
                            child: ListView.separated(
                                padding: EdgeInsets.symmetric(horizontal: 23.w),
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      navigateTo(
                                          context,
                                          CartDetailsScreen(
                                            itemCart: state.cartEntity.items![index],
                                          ));
                                    },
                                    child: ItemCartWidget(
                                      cubit: CartCubit.get(context),
                                      itemCart: state.cartEntity.items![index],
                                      cartId: CartCubit.get(context)
                                          .cartEntity!
                                          .id!,
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) {
                                  return SizedBox(
                                    height: 20.h,
                                  );
                                },
                                itemCount: state.cartEntity.items!.length),
                          ),
                          OrderSummaryWidget(
                            orderSummary: state.cartEntity.orderSummary,
                            cartId: state.cartEntity.id!,
                          )
                        ],
                      );
              } else {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                );
              }
            },
          ),
        ));
  }
}
