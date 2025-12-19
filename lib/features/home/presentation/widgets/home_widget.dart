import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/home/presentation/screens/filter_screen.dart';
import 'package:giftly/features/home/presentation/screens/search_screen.dart';
import 'package:shimmer/shimmer.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../authentication/presentation/screens/login_screen.dart';
import '../../domain/entites/product_entity.dart';

class CarouselSliderWidget extends StatefulWidget {
  final Function(int) onPageChanged;
  final double height;
  final double width;
final List <String>? sliderImages;
  const CarouselSliderWidget({
    super.key,
    required this.onPageChanged,
    required this.height,
    required this.width, required this.sliderImages,
  });

  @override
  State<CarouselSliderWidget> createState() => _CarouselSliderWidgetState();
}

class _CarouselSliderWidgetState extends State<CarouselSliderWidget> {


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 186.h, // Assuming screenUtil is used for responsiveness
      child:  widget.sliderImages!.isNotEmpty?CarouselSlider.builder(
        itemCount: widget.sliderImages?.length,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          final imageUrl = widget.sliderImages?[index];
          return ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 5.w),
              child: CachedNetworkImage(
                      height: widget.height,
                      width: widget.width,
                      imageUrl: imageUrl.toString(),
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      placeholder: (context, url) => Shimmer.fromColors(
                        baseColor: AppColors
                            .colorB2B2B2, // Assuming these are your app colors
                        highlightColor: AppColors.greyColor.withOpacity(0.5),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(
                                14.r), // Assuming you use screenUtil
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.error),
                    ),
            ),
          );
        },
        options: CarouselOptions(
          viewportFraction: 1,
          initialPage: 0,
          enableInfiniteScroll: true,
          reverse: false,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 3),
          autoPlayAnimationDuration: const Duration(seconds: 1),
          autoPlayCurve: Curves.fastOutSlowIn,
          scrollDirection: Axis.horizontal,
          onPageChanged: (index, reason) {
            widget.onPageChanged(
                index);
          },
        ),
      ):Center(child: CircularProgressIndicator(color: AppColors.primaryColor,),),
    );
  }
}

class AppBarHomeWidget extends StatelessWidget {
  const AppBarHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
            onTap: () {},
            child: Stack(
              children: [
                Icon(
                  Icons.notifications_none, // Notification icon
                  size: 30, // Icon size
                  color: AppColors.greyColor, // Icon color
                ),
                Positioned(
                  left: 20.w, // Position the circle to the top right corner
                  top: 9.h,
                  child: Container(
                    padding: EdgeInsets.all(2), // Padding for the red circle
                    decoration: BoxDecoration(
                      color: Colors.red, // Red color for the badge
                      shape: BoxShape.circle, // Make it circular
                    ),
                    constraints: BoxConstraints(
                      minWidth: 5, // Minimum size for the circle
                      minHeight: 5, // Minimum size for the circle
                    ),
                  ),
                ),
              ],
            )),
        Spacer(),
        Image.asset(ImagesPath.logo,
            height: 30.h, width: 30.w, fit: BoxFit.fill),
      ],
    );
  }
}

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key, this.onChanged, this.onTap,  this.readOnly=false,  this.controller});
final   void Function(String)?onChanged;
final   void Function()? onTap;
final   bool readOnly;
final TextEditingController ?controller;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 281.w,
          child: CustomTextFormField(controller:controller ,
            readOnly:readOnly ,
            onTap:onTap ,
            onChanged: onChanged,
              customPrefix: GestureDetector( onTap:(){navigateTo(context, SearchScreen());},child: Icon(Icons.search)),
              hintText: "بتدور علي ايه؟..",
              hintTextColor: AppColors.color727272,
              obscureText: false,
              type: TextInputType.text),
        ),
        SizedBox(
          width: 9.w,
        ),
        GestureDetector(onTap:(){navigateTo(context,   token==''? LoginScreen():  FilterScreen());},
          child: Container(
              padding: EdgeInsetsDirectional.all(13.w),
              decoration: BoxDecoration(
                  color: AppColors.secondaryColor, shape: BoxShape.circle),
              child: SvgPicture.asset(ImagesPath.setting_search,
                  width: 24.w, height: 24.h, fit: BoxFit.fill)),
        )
      ],
    );
  }
}

class TypesOfPrinting extends StatelessWidget {
  const TypesOfPrinting({super.key, this.onTap, required this.productEntity});
  final void Function()? onTap;

 final  ProductEntity productEntity;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 18.r),
          decoration: BoxDecoration(
              color: AppColors.colorF5F5F5,
              borderRadius: BorderRadius.circular(18.r),
              border: Border.all(color: AppColors.colorEBEAE5, width: 1)),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(21),

        child: CustomCashedNetworkImage(     width: 135.w,
          height: 146.h,
          imageUrl:
          productEntity.photoUrl.toString(),


       )

              ),
              SizedBox(
                width: 12.w,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      productEntity.name??"ptkpjhojohj0ojltjljojgtojojgjogtjgtjg",
                      style: Theme.of(context).textTheme.titleSmall!.apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.colorB16668,
                          ),
                    ),
                    SizedBox(height: 8.h),
                    Text("""${productEntity.description}""",

                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.blackColor,
                          )
                          .copyWith(
                              fontSize: 11,
                              height: 1.3.h,
                              fontWeight: FontWeight.w500),
                    ),
                    Align(
                     alignment: Alignment.centerLeft,
                      child: Text(
                        "عرض المزيد",
                        style: Theme.of(context).textTheme.titleSmall!.apply(
                              decoration: TextDecoration.underline,
                              fontSizeFactor: 1.sp,
                              color: AppColors.primaryColor,
                            ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          )),
    );
  }
}
