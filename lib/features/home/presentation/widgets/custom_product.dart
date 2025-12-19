import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../../../../core/utils/component_in_general.dart';
import '../controller/home_cubit.dart';

class CustomProduct extends StatefulWidget {
  const CustomProduct({
    super.key,
    required this.color,
    this.isTracking = true,
    required this.productEntity,
    this.isFavorite,
    this.cubit, required this.isFavoriteScreen,  this.isActive=true,
  });

  final Color color;
  final bool isTracking;
  final ProductEntity? productEntity;
  final bool? isFavorite;
  final bool isFavoriteScreen;
  final bool isActive;
  final HomeCubit? cubit;

  @override
  State<CustomProduct> createState() => _CustomProductState();
}

class _CustomProductState extends State<CustomProduct> {
  late bool isFavorite;
  @override
  void initState() {
    super.initState();
    isFavorite = widget.isFavorite ?? false;
  }
  void toggleFavorite() {
    if (widget.productEntity?.id == null) return;
    setState(() {
      isFavorite = !isFavorite;
    });
    if (isFavorite) {
      widget.cubit?.addFavourite(productId: widget.productEntity!.id!);

    } else {
      widget.cubit?.deleteFavourite(productId: widget.productEntity!.id!);

    }
    widget.cubit?.getAllProductFavourites();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          height: 231.h,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadiusDirectional.circular(18.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 65.h),
              Text(
                widget.productEntity?.name ?? "",
                style: Theme.of(context).textTheme.labelLarge!.apply(
                  fontSizeFactor: 1.sp,
                  color: AppColors.color303030,
                ),
              ),
              SizedBox(height: 8.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.productEntity?.avgRating?.toString() ?? "",
                    style: Theme.of(context).textTheme.headlineLarge!.apply(
                      fontSizeFactor: 1.sp,
                      color: AppColors.color303030,
                    ),
                  ),
                  Icon(Icons.star, color: AppColors.colorFFD233),
                ],
              ),
              SizedBox(height: 5.w),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.productEntity?.priceAfterSale == 0
                        ? "${widget.productEntity?.totalPrice?.toString().split(".").first ?? "0"} جنيه "
                        : "${widget.productEntity?.priceAfterSale?.toString().split(".").first ?? "0"} جنيه بدلا من",
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .apply(
                      fontSizeFactor: 1.sp,
                      color: AppColors.blackColor,
                    )
                        .copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
  if(widget.productEntity?.priceAfterSale != 0&&  widget.productEntity?.totalPrice != null)
                  Text(
                    widget.productEntity!.totalPrice
                        .toString()
                        .split(".")
                        .first,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .apply(
                      fontSizeFactor: 1.sp,
                      color: AppColors.blackColor,
                      decoration: TextDecoration.lineThrough,
                    )
                        .copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20.w),
               Text(
                "تسوق الان",
                style: Theme.of(context).textTheme.labelLarge!.apply(
                  decoration: TextDecoration.underline,
                  fontSizeFactor: 1.sp,
                  color: AppColors.colorB16668,
                ),
              ),
SizedBox(height: 6.h,),
             widget.isActive?      Container(
                padding: EdgeInsets.all(5.h),margin:EdgeInsets.all(5.h) ,
                
                decoration: BoxDecoration(color: widget.productEntity?.isActive==true?AppColors.greenColor:AppColors.redColor,borderRadius: BorderRadius.circular(12.r)),
                child: Text(
                  widget.productEntity?.isActive==true?   "متوفر الان":"غير متوفر الان ",
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                    fontSizeFactor: 1.sp,
                    color: AppColors.whiteColor,
                  )
                      .copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                  ),
                ),
              ):SizedBox()

            ],
          ),
        ),
        Positioned(
          left: 40.w,
          top: -50.h,
          child: CustomCashedNetworkImage(
            width: 106.w,
            height: 106.h,
            imageUrl: widget.productEntity?.photoUrl ?? '',
          ),
        ),
        if (widget.isTracking)
          Positioned(
            left: -5.w,
            top: 2,
            child: IconButton(
              onPressed: (){},
              icon: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  Future<void> deleteAndRefreshFavourites() async {
                    await HomeCubit.get(context).deleteFavourite(productId: widget.productEntity!.id!);
                    HomeCubit.get(context).getAllProductFavourites();
                  }

                  void handleFavoriteAction() {
                    if (widget.isFavoriteScreen) {
                      deleteAndRefreshFavourites();
                    } else {
                      toggleFavorite();
                    }
                  }

                  final isFavoriteIconColor = widget.isFavoriteScreen
                      ? AppColors.redColor:(isFavorite ? Colors.red : Colors.grey);


                  return GestureDetector(
                    onTap: handleFavoriteAction,
                    child: Icon(
                      Icons.favorite,
                      color: isFavoriteIconColor,
                      size: 27.r,
                    ),
                  );
                },
              ),

            ),
          ),
      ],
    );
  }
}