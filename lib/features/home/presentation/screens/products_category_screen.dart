import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/screens/products_details_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../controller/home_cubit.dart';
import '../widgets/custom_product.dart';
import '../widgets/home_widget.dart';

class ProductsCategoryScreen extends StatelessWidget {
  const ProductsCategoryScreen({super.key, required this.id});

  final int id;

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

    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getCategoryById(id),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          var data = HomeCubit.get(context).categoryByIdEntity;
          return Skeletonizer(
            containersColor: Colors.white,
            effect: PulseEffect(
                from: Colors.grey, to: Colors.grey.withOpacity(0.5)),
            enabled: data == null,
            child: Scaffold(
                appBar: CustomAppBar(
                  title: data?.name ?? "",
                  context: context,
                ),
                body: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
                  child: Column(
                    children: [
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                       var   cubit=HomeCubit.get(context);
                          return Expanded(
                            child: Column(
                              children: [
                                SearchWidget(
                                  onChanged: (v) {
                                    HomeCubit.get(context).filterSearch(id: id,productName: v);

                                  },
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                state is FilterSearchSuccessState ? state.products.isNotEmpty
                                    ? Expanded(
                                        child: GridView.builder(
                                            itemCount:
                                                state.products?.length ?? 10,
                                            padding: EdgeInsetsDirectional.only(
                                                top: 60.h),
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              childAspectRatio: 0.8,
                                              mainAxisSpacing: 65,
                                              crossAxisSpacing: 10,
                                            ),
                                            physics: BouncingScrollPhysics(),
                                            scrollDirection: Axis.vertical,
                                            itemBuilder: (context, index) {
                                              List<Color> repeatedColors =
                                                  List.generate(
                                                state.products.length,
                                                (index) => colors[
                                                    index % colors.length],
                                              );

                                              return GestureDetector(
                                                  onTap: () {
                                                    navigateTo(
                                                        context,
                                                        ProductsDetailsScreen(isActive: state
                                                            .products[
                                                        index]
                                                            .isActive??
                                                            false,
                                                          id: state
                                                                  .products[
                                                                      index]
                                                                  .id ??
                                                              0,
                                                        ));
                                                  },
                                                  child: CustomProduct(
                                                    isFavoriteScreen: false,
                                                    color:
                                                        repeatedColors[index],
                                                    productEntity:
                                                        state.products[index],
                                                    isFavorite: state
                                                            .products[index]
                                                            .isFavorite ??
                                                        false,
                                                  ));
                                            }),
                                      ):Column(
                          children: [
                          SizedBox(height: 200.h,),
                          Center(
                          child: Text(
                          "لا يوجد منتج بهذا الاسم",
                          style: Theme.of(context).textTheme.labelLarge!.apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.color303030,
                          ),
                          ),
                          ),
                          ],
                          )
                                    : state is FilterSearchErrorState
                                        ? Text(state.errorMessage)
                                        : data?.products?.length==0?Column(
                                  children: [
                                    SizedBox(height: 200.h,),
                                    Center(
                                      child: Text(
                                        "لا يوجد منتجات بهذا القسم",
                                        style: Theme.of(context).textTheme.labelLarge!.apply(
                                          fontSizeFactor: 1.sp,
                                          color: AppColors.color303030,
                                        ),
                                      ),
                                    ),
                                  ],
                                ):             Expanded(
                                            child: GridView.builder(
                                                itemCount:
                                                    data?.products?.length ??
                                                        10,
                                                padding:
                                                    EdgeInsetsDirectional.only(
                                                        top: 60.h),
                                                gridDelegate:
                                                    SliverGridDelegateWithFixedCrossAxisCount(
                                                  crossAxisCount: 2,
                                                  childAspectRatio: 0.8,
                                                  mainAxisSpacing: 65,
                                                  crossAxisSpacing: 10,
                                                ),
                                                physics:
                                                    BouncingScrollPhysics(),
                                                scrollDirection: Axis.vertical,
                                                itemBuilder: (context, index) {
                                                  List<Color> repeatedColors =
                                                      List.generate(
                                                    data?.products?.length ??
                                                        10,
                                                    (index) => colors[
                                                        index % colors.length],
                                                  );

                                                  return GestureDetector(
                                                      onTap: () {
                                                        navigateTo(
                                                            context,
                                                            ProductsDetailsScreen(
                                                              id: data
                                                                      ?.products?[
                                                                          index]
                                                                      .id ??
                                                                  0, isActive: data
                                                                ?.products?[
                                                            index]
                                                                .isActive ??
                                                                false,
                                                            ));
                                                      },
                                                      child: CustomProduct(
                                                        isFavoriteScreen: false,
                                                        cubit:cubit,

                                                        isFavorite: data?.products?[index]
                                                          .isFavorite??false,
                                                        color: repeatedColors[
                                                            index],
                                                        productEntity: data
                                                            ?.products?[index],
                                                      ));
                                                }),
                                          )
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                )),
          );
        },
      ),
    );
  }
}
