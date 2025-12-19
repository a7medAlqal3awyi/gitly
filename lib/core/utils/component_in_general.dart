import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/profile/presentation/screens/notifications_screen.dart';
import 'app_color.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

import 'constant.dart';
import 'images_paths.dart';

class CustomTextFormField extends StatelessWidget {
  final IconData? suffix;
  final Widget? customSuffix;
  final Widget? customPrefix;
  final IconData? prefix;
  final TextEditingController? controller;
  final bool obscureText;
  final String? hintText;
  final String? Function(String? val)? validator;
 final  void Function()? onTap;
  dynamic suffixPressed;
  dynamic prefixPressed;
  final double width;
  final TextInputType type;
  double? iconSize = 20.r;
  double? borderRadius;
  BorderRadius? customBorderRadius;
  void Function(String)? onChanged;
  Color? borderColor;
  Color? hintTextColor;
  Color? fillColor;
  double? borderWidth;
  bool? readOnly = false;
  int? maxLines;
  List<TextInputFormatter>? inputFormatters = [];
  FocusNode ?focusNode;
  CustomTextFormField({
    Key? key,this.focusNode,
    this.controller,
    required this.obscureText,
    this.suffixPressed,
    this.hintText,
    this.suffix,
    this.validator,
    required this.type,
    this.onTap,
    this.width = double.infinity,
    this.customBorderRadius,
    this.prefixPressed,
    this.prefix,
    this.iconSize,
    this.inputFormatters,
    this.onChanged,
    this.readOnly = false,
    this.customSuffix,
    this.customPrefix,
    this.borderColor = const Color(0xffEBEAEB),

    this.hintTextColor = const Color(0xffB7B7B7),
    this.fillColor = const Color(0xffFBFBFB),

    this.borderRadius = 21,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode:focusNode,
      clipBehavior:Clip.none,
      controller: controller,
      keyboardType: type,
      obscureText: obscureText,
      onChanged: onChanged,
      onTap: onTap,
      inputFormatters: inputFormatters,
      readOnly: readOnly!,
      maxLines: maxLines,
      style: Theme.of(context).textTheme.displayLarge!.apply(
            fontSizeFactor: 1.sp,
            color: AppColors.blackColor,
          ),
      validator: validator,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: hintText,labelStyle:  Theme.of(context)
          .textTheme
          .bodyLarge!
          .apply(fontSizeFactor: 1.sp, color: hintTextColor,).copyWith(fontWeight: FontWeight.bold),
        filled: true,
        fillColor: fillColor,
        errorMaxLines: 2,
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: customBorderRadius != null? customBorderRadius!:BorderRadius.circular(borderRadius!).r,
            borderSide: BorderSide(
              color: AppColors.redColor,
            )),
        hintStyle: Theme.of(context)
            .textTheme
            .headlineLarge!
            .apply(fontSizeFactor: 1.sp, color: hintTextColor),
        errorBorder: OutlineInputBorder(
            borderRadius: customBorderRadius != null? customBorderRadius!:BorderRadius.circular(borderRadius!).r,
            borderSide: BorderSide(
              color: AppColors.redColor,
            )),
        focusedBorder: OutlineInputBorder(
          borderRadius:customBorderRadius != null? customBorderRadius!: BorderRadius.circular(borderRadius!).r,
          borderSide: BorderSide(color: borderColor!, strokeAlign: 1),
        ),
        errorStyle: Theme.of(context)
            .textTheme
            .headlineMedium!
            .apply(fontSizeFactor: 1.sp, color: AppColors.redColor),
        enabledBorder: OutlineInputBorder(
          borderRadius:customBorderRadius != null? customBorderRadius!: BorderRadius.circular(borderRadius!).r,
          borderSide: BorderSide(
            color: borderColor!,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 17.w),
        prefixIcon: (customPrefix != null)
            ? customPrefix
            : prefix != null
                ? Icon(
                    prefix,
                    color: AppColors.primaryColor,
                    size: iconSize,
                  )
                : null,
        suffixIcon:
        (customSuffix != null)
            ? customSuffix
            : suffix != null
                ? IconButton(
                    onPressed: suffixPressed,
                    icon: Icon(
                      suffix,
                      color: AppColors.greyColor,
                      size: iconSize,
                    ))
                : null,
      ),
    );
  }
}

PreferredSize CustomAppBar({

  required String title,
  int appBarHeight = 70,
  required BuildContext context,
  void Function()? onPressed,
  Widget? actions,
  Widget? leading,
   bool isBackgroundColor=false
}) {
  return PreferredSize(
    preferredSize: Size(double.infinity, appBarHeight.h),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(backgroundColor: isBackgroundColor?AppColors.colorFBFBFB:AppColors.whiteColor,

        actions:[ actions == null
            ? GestureDetector(
                onTap: onPressed == null
                    ? () {
                        Navigator.pop(context);
                      }
                    : onPressed,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(end:21.w),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.blackColor,
                  ),
                ),
              )
            : actions,],


        leading: leading == null
            ? InkWell(
          onTap: onPressed == null
              ? () {
            navigateTo(context,token==''? LoginScreen():  NotificationsScreen());          }              : onPressed,

          child:        GestureDetector(
            child: Padding(
              padding:EdgeInsetsDirectional.symmetric(horizontal: 13.w,vertical: 10.h),
              child: SvgPicture.asset(ImagesPath.notifications,height:10.h,width:10.w, fit:BoxFit.fill),
            ),
          ),

        )
            : leading ,












        title: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .apply(color: AppColors.blackColor,
                fontSizeFactor: 1.sp,
              )
              .copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    ),
  );
}

class CustomCashedNetworkImage extends StatelessWidget {
  const CustomCashedNetworkImage({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.circle = false,
    this.borderRadius = 8,
    this.boxFit = BoxFit.fill,
  });

  final double? width;
  final double? height;
  final double? borderRadius;
  final String imageUrl;
  final bool? circle;
  final BoxFit? boxFit;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      height: height == null ? null : height!.h,
      width: width == null ? null : width!.w,
      imageBuilder: (context, imageProvider) => Container(
        decoration: BoxDecoration(
          shape: (circle!) ? BoxShape.circle : BoxShape.rectangle,
          borderRadius:
          (circle!) ? null : BorderRadius.circular(borderRadius!.r),
          image: DecorationImage(
            image: imageProvider,
            fit: boxFit,
          ),
        ),
      ),
      imageUrl: imageUrl,
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Color(0xffF1EFEF),
        highlightColor: Color(0xffF9F8F8),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            shape: (circle!) ? BoxShape.circle : BoxShape.rectangle,
            borderRadius:
            (circle!) ? null : BorderRadius.circular(borderRadius!.r),
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        height: height == null ? null : height!.h,
        width: width == null ? null : width!.w,
        decoration: BoxDecoration(
            shape: (circle!) ? BoxShape.circle : BoxShape.rectangle,
            image: DecorationImage(
              fit: BoxFit.fill,
              image: NetworkImage(
                'https://t4.ftcdn.net/jpg/02/15/84/43/240_F_215844325_ttX9YiIIyeaR7Ne6EaLLjMAmy4GvPC69.jpg',
              ),
            )),
      ),
      fit: boxFit,
    );
  }
}
class CustomButton extends StatelessWidget {
  const CustomButton({ required this.width,
    this.isLoading=true,
    this.isColor=true,
    this.isCancel=true,
    this.isColor1=false,

    this.onTap,
    super.key,
    required this.text, required this.color,
  });

final bool  isCancel;
 final String text;
 final double width;
final bool isLoading ;
final bool isColor ;
final bool isColor1 ;
final Color color ;
 final void Function()?onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap ,
      child: Container(height:isCancel? 50.h:35.h,width:width ,
          decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(12.r),
            border: Border.all(color:AppColors.primaryColor),
            color:color,
          ),
          child: isLoading ?Center(
            child: Text(
                    text,
                    style:isCancel? Theme.of(context)
              .textTheme
              .bodyMedium!
              .apply(fontSizeFactor: 1.sp)
              .copyWith(
                color: isColor?AppColors.whiteColor:isColor1?AppColors.primaryColor:AppColors.blackColor,
                fontWeight: FontWeight.w400,
              ) :Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .apply(fontSizeFactor: 1.sp)
                        .copyWith(
                      color: isColor?AppColors.whiteColor:isColor1?AppColors.primaryColor:AppColors.blackColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
          ):Center(child:Center(child:CircularProgressIndicator(color:AppColors.whiteColor)))),
    );
  }
}
