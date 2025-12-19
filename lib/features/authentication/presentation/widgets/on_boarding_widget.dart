import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/utils/app_color.dart';
import '../../domain/entites/on_Boarding_model.dart';


class onBoardingWidget extends StatelessWidget {
  const onBoardingWidget({
    super.key,
    required this.width,
    required this.index,
    required this.boarding,
    required this.boardController,
  });

  final double width;
  final int index;
  final List<OnBoardingModel> boarding;
  final PageController boardController;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [


      SvgPicture.asset( fit:BoxFit.fill,
            width: 341.w,
            height: 286.h,
            boarding[index].image,
          ),
          SizedBox(
            height: 30.h,
          ),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: '${ boarding[index].body}\n', // This part is normal text
              style: Theme.of(context).textTheme.bodyMedium!.apply(
                fontSizeFactor: 1.sp,
                color: AppColors.blackColor,
              ),
              children: <TextSpan>[
                if(boarding[index].secondBody!=null)TextSpan(
                  text: boarding[index].secondBody,
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    fontSizeFactor: 1.sp,
                    color: AppColors.blackColor,
                  ),
                ),
              ],
            ),
          ),



        ],
      ),
    );
  }
}