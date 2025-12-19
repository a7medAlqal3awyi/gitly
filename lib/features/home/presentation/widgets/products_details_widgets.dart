import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/features/home/domain/entites/color_size_entity.dart';
import 'package:giftly/features/home/presentation/widgets/home_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/component_in_general.dart';
import '../controller/home_cubit.dart';

class TextTitle extends StatelessWidget {
  const TextTitle({super.key, required this.title, });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .labelLarge!
            .apply(
              fontSizeFactor: 1.sp,
              color: AppColors.blackColor,
            )
            .copyWith(fontWeight: FontWeight.w400, height: 0.5));
  }
}

class ColorPickerWidget extends StatefulWidget {
  final Function(int) onColorSelected;
  final  bool isFilter;
  final List<dynamic>? colors;
 final  TextEditingController? ColorController;
  const ColorPickerWidget(
      {Key? key, required this.onColorSelected, required this.colors, required this.ColorController,
      required this.isFilter
      })
      : super(key: key);

  @override
  _ColorPickerWidgetState createState() => _ColorPickerWidgetState();
}

class _ColorPickerWidgetState extends State<ColorPickerWidget> {
  int ?selectedColorIndex ;
  @override
  void initState() {
    if(widget.isFilter==false){
      widget.ColorController?.text= widget.colors!=null?    widget.colors![0]:"";
    }else


    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if(widget.isFilter==false){

      selectedColorIndex=0;

    }
    return SizedBox(
      height: 40.h,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: widget.colors?.length ?? 2,
          itemBuilder: (context, index) {
            var hexColor = widget.colors![index];
            Color colorFromBackend() {
              final colorValue = int.parse((widget.isFilter?hexColor.hexCode.replaceFirst('#', '0xff'):hexColor.replaceFirst('#', '0xff')));
              return Color(colorValue);
            }

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedColorIndex = index;
                  widget.ColorController?.text=widget.isFilter? widget.colors![index].hexCode:widget.colors![0];
                });
                widget.onColorSelected(selectedColorIndex!);
              },
              child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 6.w),
                  padding: EdgeInsets.all(10.h),
                  decoration: BoxDecoration(
                    color: selectedColorIndex == index
                        ? AppColors.colorFFF9F3
                        : AppColors.whiteColor,
                    borderRadius: BorderRadiusDirectional.circular(8),
                    border: Border.all(
                      color: selectedColorIndex == index
                          ? Color.fromRGBO(0, 0, 0, 0.04)
                          : AppColors.whiteColor,
                      width: 1,
                    ),
                  ),
                  child: CircleAvatar(
                    backgroundColor: colorFromBackend(),
                    radius: 9,
                  )),
            );
          }),
    );
  }
}

class SelectedSizeWidget extends StatefulWidget {
  final Function(int) onColorSelected;
  final TextEditingController ?sizeController;

  final List<dynamic>? size;
  final  bool isFilter;

  const SelectedSizeWidget(
      {Key? key, required this.onColorSelected, required this.size, this.sizeController, required this.isFilter})
      : super(key: key);

  @override
  _SelectedSizeWidgetState createState() => _SelectedSizeWidgetState();
}

class _SelectedSizeWidgetState extends State<SelectedSizeWidget> {
  int? selectedColorIndex ;

  @override
  void initState() {
    if(widget.isFilter==false){
      widget.sizeController?.text=  widget.size!=null?widget.size![0]:"";

    }
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    if(widget.isFilter==false){

      selectedColorIndex=0;

    }
    return SizedBox(
      height: 70.h,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: widget.size?.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedColorIndex = index;
                 widget. sizeController?.text= widget.isFilter? widget.size![index].size:widget.size![index];
                });
                widget.onColorSelected(selectedColorIndex!);
              },
              child: Container(
                clipBehavior: Clip.none,
                margin: EdgeInsets.symmetric(horizontal: 6.w),
                padding: EdgeInsets.all(8.h),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selectedColorIndex == index
                      ? AppColors.colorB16668
                      : AppColors.colorF8F9FA,
                ),
                child: Center(
                  child: Text(widget.isFilter?widget.size![index].size :widget.size?[index]?? "",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .apply(
                            fontSizeFactor: 1.sp,
                            color: selectedColorIndex == index
                                ? AppColors.whiteColor
                                : AppColors.primaryColor,
                          )
                          .copyWith(
                              fontWeight: FontWeight.w400, fontSize: 15.sp)),
                ),
              ),
            );
          }),
    );
  }
}

class CustomSelected extends StatelessWidget {
  const CustomSelected({super.key, required this.icon, required this.title});
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(12.h),
        decoration: BoxDecoration(
            color: AppColors.colorF7D7DA,
            borderRadius: BorderRadius.circular(5.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Text(title,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .apply(
                      fontSizeFactor: 1.sp,
                      color: AppColors.color919191,
                    )
                    .copyWith(
                      fontWeight: FontWeight.bold,
                    )),
            Spacer(),
            Icon(
              icon,
              color: AppColors.colorB16668,
              size: 25,
            ),
            SizedBox(
              width: 14.w,
            )
          ],
        ));
  }
}

class CustomPaymentButton extends StatefulWidget {
  const CustomPaymentButton({super.key,
  this.isLoading=true, required this.favorite, this.onTapCart, required this.id, required this.cubit,
  });
  final void Function()? onTapCart;
 final  bool isLoading;
 final  bool favorite;
 final int id;
final HomeCubit cubit;
  @override
  State<CustomPaymentButton> createState() => _CustomPaymentButtonState();
}

class _CustomPaymentButtonState extends State<CustomPaymentButton> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.favorite;
  }
  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });

    if (isFavorite) {
      widget.cubit.addFavourite(productId: widget.id!);
    } else {
      widget.cubit.deleteFavourite(productId: widget.id!);
    }
    widget.cubit.getAllProductFavourites();

  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 5.h, start: 15.w, end: 15.w),
      child: Row(
        children: [
          CustomButton(isLoading: widget.isLoading,
            width: 260.5.w,
            onTap: widget.onTapCart,
            text: 'اضف الي العربة',
            color: AppColors.primaryColor,
          ),
          SizedBox(
            width: 10.w,
          ),

      GestureDetector(
        onTap:toggleFavorite ,
        child: Container(height:50.h,width:50.w ,
            decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(12.r),
              border: Border.all(color:AppColors.primaryColor),

            ),
            child: Icon(Icons.favorite,color:isFavorite?AppColors.redColor:AppColors.greyColor,size: 30,)),
      )

        ],
      ),
    );
  }
}

class ProductImageStack extends StatelessWidget {
  final int activeIndex;
  final Function(int) onPageChanged;

  final List<String>? sliderImages;

  const ProductImageStack({
    Key? key,
    required this.activeIndex,
    required this.onPageChanged,
    required this.sliderImages,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 400.h,
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
          ),
          child: CarouselSliderWidget(
            width: 375.w,
            height: 299.h,
            onPageChanged: onPageChanged,
            sliderImages: sliderImages,
          ),
        ),
        Positioned(
          bottom: 23.h,
          left: 175.w,
          child: AnimatedSmoothIndicator(
            effect: ExpandingDotsEffect(
              dotColor: const Color(0xffE9F5F4),
              dotHeight: 10.w,
              expansionFactor: 3,
              dotWidth: 11.w,
              spacing: 7.w,
              activeDotColor: AppColors.color1F1D1C,
            ),
            count: 2, // You can pass the count dynamically if needed
            activeIndex: activeIndex,
          ),
        ),
        Positioned(
          top: 30.h,
          left: 20.w,
          child: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_forward_ios,
              color: AppColors.blackColor,
              size: 28,
            ),
          ),
        ),
      ],
    );
  }
}
