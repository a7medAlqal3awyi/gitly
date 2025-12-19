import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/features/home/presentation/screens/products_details_screen.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/constant.dart';
import '../../domain/entites/product_entity.dart';
import '../controller/home_cubit.dart';
import '../widgets/custom_product.dart';
import '../widgets/home_widget.dart';
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController=TextEditingController();

  List<Color> colors = [
    AppColors.colorF7D7DA,
    AppColors.colorAEC9DC,
    AppColors.colorD3C6A4,
    AppColors.colorD1CCC6,
    AppColors.colorF7D7DA,
    AppColors.colorD3C6A4,
  ];

  @override
  void dispose() {
    this.searchController;
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "البحث", context: context ),
      body: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 17.w),
        child: BlocProvider(
          create: (context) => sl<HomeCubit>()..getAllProducts(),
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {


              return Column(children: [
                SearchWidget(controller: searchController,
                  onChanged: (v) {
                    HomeCubit.get(context).searchByName(searchController.text);
                  },
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    var cubit = HomeCubit.get(context);

                    if (searchController.text.isEmpty) {
                      return _buildProductGrid(cubit.products);
                    }

                    if (state is SearchProductLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is SearchProductSuccessState) {
                      if (state.products.isNotEmpty) {
                        return _buildProductGrid(state.products);
                      } else {
                        return Column(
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
                        );
                      }
                    }

                    return _buildProductGrid(cubit.products);
                  },
                )


              ],);
            },
          ),
        ),
      ),
    );
  }
  // Reusable method for GridView
  Widget _buildProductGrid(List<ProductEntity> products) {
    return Expanded(
      child: GridView.builder(
        itemCount: products.length,
        padding: EdgeInsetsDirectional.only(top: 60.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          mainAxisSpacing: 65,
          crossAxisSpacing: 10,
        ),
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          List<Color> repeatedColors = List.generate(
            products.length,
                (index) => colors[index % colors.length],
          );

          return GestureDetector(
            onTap: () {
              navigateTo(
                context,
                ProductsDetailsScreen(id: products[index].id ?? 0, isActive: products[index].isActive ?? false,),
              );
            },
            child: CustomProduct(
              isFavoriteScreen: false,
              cubit: HomeCubit.get(context),
              isFavorite: products[index].isFavorite ?? false,
              color: repeatedColors[index],
              productEntity: products[index],
            ),
          );
        },
      ),
    );
  }
}

