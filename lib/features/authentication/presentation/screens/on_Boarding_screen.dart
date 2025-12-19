import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/features/authentication/presentation/screens/welcome_screen.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../../core/utils/shared _pref.dart';
import '../../domain/entites/on_Boarding_model.dart';
import '../widgets/on_boarding_widget.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

bool islast = false;



class _OnBoardingScreenState extends State<OnBoardingScreen> {
  var boardController = PageController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.w, ),
        child: Column(
          children: [
            SizedBox(
          height: 34.h,
        ),

            SizedBox(height:600.h ,
              child: PageView.builder(
                physics: const BouncingScrollPhysics(),
                onPageChanged: (int index) {
                  if (index == boarding.length - 1) {
                    setState(() {
                      islast = true;
                    });
                    PreferenceUtils.setBool(
                      SharedKeys.onBoarding,
                      true,
                    );

                    print('last');
                  } else {
                    print(' not last');
                    setState(() {
                      islast = false;
                    });
                  }
                },
                controller: boardController,
                itemBuilder: (context, index) => Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap:(){

                            PreferenceUtils.setBool(
                              SharedKeys.onBoarding,
                              true,
                            );
                            navigateAndRemove(
                              context,
                              const WelcomeScreen(),
                            );

                        },
                          child: Text(
                            "تخطي",
                            style: Theme.of(context).textTheme.bodyMedium!.apply(
                                  fontSizeFactor: 1.sp,
                                  color: AppColors.colorB7B7B7,
                                ),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "${boarding[index].numberScreen}/3",
                          style: Theme.of(context).textTheme.bodySmall!.apply(
                                fontSizeFactor: 1.sp,
                                color: AppColors.colorB7B7B7,
                              ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 90.h,
                    ),
                    onBoardingWidget(
                        index: index,
                        width: width,
                        boarding: boarding,
                        boardController: boardController),
                  ],
                ),
                itemCount: boarding.length,
              ),
            ),
            SizedBox(
              height: 100.h,
            ),
            CustomButton(
width: MediaQuery.sizeOf(context).width,
                  text: islast ? "ابدا الان" : 'التالي', color:AppColors.primaryColor ,

                onTap: () {
                  if (islast) {
                    PreferenceUtils.setBool(
                      SharedKeys.onBoarding,
                      true,
                    );
                    navigateAndRemove(
                      context,
                      const WelcomeScreen(),
                    );
                  } else {
                    boardController.nextPage(
                      duration: const Duration(
                        milliseconds: 750,
                      ),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
  }
}
