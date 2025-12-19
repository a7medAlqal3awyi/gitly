import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/controller/home_cubit.dart';
import 'package:giftly/features/home/presentation/screens/products_details_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../widgets/custom_product.dart';
import '../widgets/home_widget.dart';
import 'favorites_empty_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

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
            title: 'المفضلة',
            context: context,
            leading: SizedBox(),
            actions: SizedBox()),
        body: Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 17.w),
          child: BlocProvider(
            create: (context) => sl<HomeCubit>()..getAllProductFavourites(),
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                var cubit = HomeCubit.get(context);
                return Column(
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Expanded(
                      child: Skeletonizer(
                        enabled:
                            HomeCubit.get(context).productsFavourites == null,
                        child: HomeCubit.get(context)
                                .productsFavourites
                                .isNotEmpty
                            ? GridView.builder(
                                itemCount: HomeCubit.get(context)
                                    .productsFavourites
                                    .length,
                                padding: EdgeInsetsDirectional.only(top: 60.h),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.8,
                                  mainAxisSpacing: 70,
                                  crossAxisSpacing: 10,
                                ),
                                physics: BouncingScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                itemBuilder: (context, index) {
                                  List<Color> repeatedColors = List.generate(
                                    HomeCubit.get(context)
                                        .productsFavourites
                                        .length,
                                    (index) => colors[index % colors.length],
                                  );

                                  return GestureDetector(
                                    onTap: () {
                                      navigateTo(
                                          context,
                                          ProductsDetailsScreen(
                                            id: HomeCubit.get(context)
                                                    .productsFavourites[index]
                                                    .id ??
                                                0,
                                            isActive: HomeCubit.get(context)
                                                    .productsFavourites[index]
                                                    .isActive ??
                                                false,
                                          ));
                                    },
                                    child: CustomProduct(
                                      cubit: cubit,
                                      isFavoriteScreen: false,
                                      isFavorite: HomeCubit.get(context)
                                          .productsFavourites[index]
                                          .isFavorite,
                                      color: repeatedColors[index],
                                      productEntity: HomeCubit.get(context)
                                          .productsFavourites[index],
                                    ),
                                  );
                                })
                            : FavoritesEmptyScreen(),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ));
  }
}
