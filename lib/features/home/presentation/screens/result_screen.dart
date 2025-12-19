import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';
import 'package:giftly/features/home/presentation/controller/home_cubit.dart';
import 'package:giftly/features/home/presentation/screens/products_details_screen.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../widgets/custom_product.dart';
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.products, required this.cubit});
final List<ProductEntity>products;
final HomeCubit cubit;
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
    return Scaffold(appBar: CustomAppBar(
      title: "النتيجة",
      context: context,
    ),body:  Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
      child: Column(
        children: [
          products?.length==0?   Column(
      children: [
        SizedBox(height: 200.h,),
      Center(
        child: Text(
          "لا يوجد منتج بهذة الموصفات",
          style: Theme.of(context).textTheme.labelLarge!.apply(
            fontSizeFactor: 1.sp,
            color: AppColors.color303030,
          ),
        ),
      ),
      ],
    ):       Expanded(
            child: GridView.builder(
                itemCount:
                products?.length ??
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
                    products?.length ??
                        10,
                        (index) => colors[
                    index % colors.length],
                  );
            
                  return GestureDetector(
                      onTap: () {
                        navigateTo(
                            context,
                            ProductsDetailsScreen(
                              id: products?[
                              index]
                                  .id ??
                                  0, isActive:  products?[
                            index]
                                .isActive??false,
                            ));
                      },
                      child: CustomProduct(isTracking:false,
                        isFavoriteScreen: false,
                        cubit:cubit,
                        isFavorite: products?[index]
                            .isFavorite??false,
                        color: repeatedColors[
                        index],
                        productEntity:products?[index],
                      ));
                }),
          ),
        ],
      ),
    )
      ,);
  }
}
