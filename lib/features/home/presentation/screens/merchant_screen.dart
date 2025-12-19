import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:giftly/features/home/presentation/controller/home_cubit.dart";
import "package:giftly/features/home/presentation/screens/products_details_screen.dart";
import "package:skeletonizer/skeletonizer.dart";
import "../../../../core/services/services_locator.dart";
import "../../../../core/utils/app_color.dart";
import "../../../../core/utils/component_in_general.dart";
import "../../../../core/utils/constant.dart";
import "../widgets/custom_product.dart";
import "../widgets/merchant_info_widget.dart";

class MerchantScreen extends StatelessWidget {
  const MerchantScreen({super.key, required this.id});
  final String? id;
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
        title: 'صفحة التاجر',
        context: context,
      ),
      body: BlocProvider(
        create: (context) => sl<HomeCubit>()..getUserWithHisProducts(id!),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return ListView.builder(itemCount: 1,
              padding: EdgeInsets.only(bottom: 25.h),
              itemBuilder: (context,index) {
                return Skeletonizer(
                  enabled:
                      HomeCubit.get(context).getUserWithHisProductsEntity == null,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(90.r),
                        child: CustomCashedNetworkImage(
                          width: 120.w,
                          height: 120.h,
                          imageUrl: HomeCubit.get(context)
                                  .getUserWithHisProductsEntity
                                  ?.filePath
                                  .toString() ??
                              "",
                          boxFit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(
                        height: 21.h,
                      ),
                      Text(
                          HomeCubit.get(context)
                                  .getUserWithHisProductsEntity
                                  ?.userName ??
                              "fkhf",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .apply(
                                fontSizeFactor: 1.sp,
                                color: AppColors.blackColor,
                              )
                              .copyWith(fontWeight: FontWeight.w400, height: 0.5)),
                      SizedBox(
                        height: 45.h,
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(horizontal: 21.w),
                        child: Row(
                          children: [
                            MerchantInfo(
                                title: "المنتجات",
                                number:
                                    "${HomeCubit.get(context).getUserWithHisProductsEntity?.productsCount}"),
                            Spacer(),
                            MerchantInfo(
                                title: "المبيعات",
                                number:
                                    "${HomeCubit.get(context).getUserWithHisProductsEntity?.orders}"),
                            Spacer(),
                            MerchantInfo(
                                title: "التقييم",
                                number:
                                    "${HomeCubit.get(context).getUserWithHisProductsEntity?.userAvgRating}")
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.only(end: 180.w),
                        child: Text("جميع المنتجات ",
                            style: Theme.of(context).textTheme.displayMedium!.apply(
                                  fontSizeFactor: 1.sp,
                                  color: AppColors.blackColor,
                                )),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      GridView.builder(physics:NeverScrollableScrollPhysics(),
                        shrinkWrap: true,

                          itemCount: HomeCubit.get(context)
                                  .getUserWithHisProductsEntity
                                  ?.products
                                  ?.length ??
                              10,
                          padding: EdgeInsetsDirectional.only(
                              top: 60.h, start: 10.w, end: 10.w),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.9,
                            mainAxisSpacing: 70.h,
                            crossAxisSpacing: 10,
                          ),
                          scrollDirection: Axis.vertical,
                          itemBuilder: (context, index) {
                            List<Color> repeatedColors = List.generate(
                              HomeCubit.get(context)
                                      .getUserWithHisProductsEntity
                                      ?.products
                                      ?.length ??
                                  10,
                              (index) => colors[index % colors.length],
                            );

                            return GestureDetector(
                                onTap: () {
                                  navigateAndReplacement(
                                      context,
                                      ProductsDetailsScreen(
                                        id: HomeCubit.get(context)
                                                .getUserWithHisProductsEntity
                                                ?.products?[index]
                                                .id ??
                                            0, isActive: HomeCubit.get(context).getUserWithHisProductsEntity
                                          ?.products?[index]
                                          .isActive ??
                                          false,
                                      ));
                                },
                                child: CustomProduct(cubit:HomeCubit.get(context) ,
                                  color: repeatedColors[index],
                                  productEntity: HomeCubit.get(context)
                                      .getUserWithHisProductsEntity
                                      ?.products?[index], isFavorite: HomeCubit.get(context)
                                    .getUserWithHisProductsEntity
                                    ?.products?[index].isFavorite??false, isFavoriteScreen: false,
                                ));
                          })
                    ],
                  ),
                );
              }
            );
          },
        ),
      ),
    );
  }
}
