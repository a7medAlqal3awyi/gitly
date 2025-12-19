import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/images_paths.dart';

class LoginWithFacebookOrGoogle extends StatelessWidget {
  const LoginWithFacebookOrGoogle({super.key, this.isCircle = false});
  final bool isCircle;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(
        "او",
        style: Theme.of(context)
            .textTheme
            .bodyLarge!
            .apply(fontSizeFactor: 1.sp, color: AppColors.blackColor),
      ),
      SizedBox(
        height: 17.h,
      ),
      Row(
        children: [
          Spacer(),
          Container(
            padding: EdgeInsets.all(1.r),
            decoration: BoxDecoration(
                border: isCircle
                    ? Border.all(color: AppColors.whiteColor)
                    : Border.all(color: AppColors.colorB7B7B7, width: 1),
                borderRadius: isCircle
                    ? BorderRadius.circular(0.r)
                    : BorderRadius.circular(32.r)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(360.r),
              child: GestureDetector(
                  onTap: () {},
                  child: SvgPicture.asset(ImagesPath.google,
                      height: 60.h, width: 60.w, fit: BoxFit.fill)),
            ),
          ),
          SizedBox(
            width: 16.w,
          ),
          Container(
            padding: EdgeInsets.all(1.r),
            decoration: BoxDecoration(
                border: isCircle
                    ? Border.all(color: AppColors.whiteColor)
                    : Border.all(color: AppColors.colorB7B7B7, width: 1),
                borderRadius: isCircle
                    ? BorderRadius.circular(0.r)
                    : BorderRadius.circular(32.r)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(360.r),
              child: GestureDetector(
                  onTap: () {},
                  child: SvgPicture.asset(ImagesPath.facebook,
                      height: 60.h, width: 60.w, fit: BoxFit.fill)),
            ),
          ),
          Spacer(),
        ],
      )
    ]);
  }
}
