import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/app_color.dart';

class TextOnpressed extends StatelessWidget {
  const TextOnpressed({super.key, required this.text ,required this.onTap});
  final  void Function()?onTap;
  final String text;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineSmall!.apply(
          fontSizeFactor: 1.sp,
          color: AppColors.primaryColor,
        ).copyWith(fontSize: 16,fontWeight: FontWeight.w400),
      ),
    );
  }
}
