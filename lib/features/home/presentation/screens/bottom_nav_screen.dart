import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:giftly/features/authentication/presentation/screens/login_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';
import '../../../../../core/services/services_locator.dart';
import '../../../../../core/utils/app_color.dart';
import '../../../../../core/utils/app_string.dart';
import '../../../../../core/utils/constant.dart';
import '../../../../../core/utils/images_paths.dart';
import '../controller/home_cubit.dart';

class BottomNavScreen extends StatefulWidget {
  int? currentIndex;

  BottomNavScreen({Key? key, required this.currentIndex}) : super(key: key);


  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  DateTime? lastPressedTime;

  @override
  Widget build(BuildContext context) {


    return BlocProvider(
      create: (context) => sl<HomeCubit>(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          var cubit = HomeCubit.get(context);
          if (cubit.currentIndex == 1 && token == '') {
            Future.delayed(Duration.zero, () {
              navigateAndReplacement(context, LoginScreen());
            });
          }
          if (cubit.currentIndex == 2 && token == '') {
            Future.delayed(Duration.zero, () {
              navigateAndReplacement(context, LoginScreen());

            });
          }

          if (cubit.currentIndex == 3 && token == '') {
            Future.delayed(Duration.zero, () {
              navigateAndReplacement(context, LoginScreen());

            });
          }
          if (widget.currentIndex != null) {
            cubit.currentIndex = widget.currentIndex!;
            widget.currentIndex = null;
          }

          print("Current Index: ${cubit.currentIndex}");
          print("Current Screen Widget: ${cubit.screen[cubit.currentIndex]}");

          return WillPopScope(
            onWillPop: () async {
              final now = DateTime.now();
              bool willPop;
              if (lastPressedTime == null ||
                  now.difference(lastPressedTime!) >
                      const Duration(seconds: 2)) {
                lastPressedTime = now;
                Fluttertoast.showToast(
                  msg: 'Press back again to exit',
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.CENTER,
                );
                willPop = false;
              } else {
                willPop = true;
              }
              return willPop;
            },
            child: Scaffold(
              backgroundColor: AppColors.whiteColor,
              bottomNavigationBar: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                child: Container(
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius:  BorderRadius.only(
                      topLeft: Radius.circular(25.r),
                      topRight: Radius.circular(25.r),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(217, 217, 217, 0.6), // Adjusted alpha value
                        offset: Offset(0, 4), // Vertical offset
                        blurRadius: 20, // Blur radius
                        spreadRadius: 0, // Spread radius
                      ),
                    ],
                  ),
                  child: StylishBottomBar(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(16.r),
                    ),
                    elevation: 150,
                    backgroundColor: AppColors.whiteColor,
                    currentIndex: cubit.currentIndex,
                    items: [
                      //  HomeScreen(),
                      //     AddOfferScreen(),
                      //     CreateProductBody(),
                      //     ServicesScreen(),
                      //     ProfileScreen(),
                      buildSalomonBottomBarItem(
                        imagePath: ImagesPath.home,
                        isSelected: 0 == cubit.currentIndex,
                      ),
                      buildSalomonBottomBarItem(
                        imagePath: ImagesPath.Favorites,
                        isSelected: 1 == cubit.currentIndex,
                      ),
                      buildSalomonBottomBarItem(
                        imagePath: ImagesPath.cart,
                        isSelected: 2== cubit.currentIndex,
                      ),


                      buildSalomonBottomBarItem(
                        imagePath: ImagesPath.user,
                        isSelected: 3 == cubit.currentIndex,
                      ),



                    ],
                    onTap: (index) {
                      cubit.changeBottom(index);
                      SystemChrome.setSystemUIOverlayStyle(
                        SystemUiOverlayStyle(
                          statusBarColor: AppColors.whiteColor,
                          statusBarBrightness: Brightness.light,
                          statusBarIconBrightness: Brightness.dark,
                        ),
                      );
                    },
                    // option: BubbleBarOptions(
                    //   opacity: 1,
                    //   padding: EdgeInsets.symmetric(vertical: 8.h , horizontal: 0.w),
                    //   borderRadius: BorderRadius.circular(30.r),
                    //   barStyle: BubbleBarStyle.horizontal,
                    //   bubbleFillStyle: BubbleFillStyle.fill,
                    // ),
                    option: AnimatedBarOptions(
                      padding: EdgeInsets.symmetric(vertical: 5.h , horizontal: 0.w),

                      iconSize: 32,
                      iconStyle: IconStyle.animated,
                      opacity: 0.3,
                    ),
                  ),
                ),
              ),
              body: cubit.screen[cubit.currentIndex],
            ),
          );
        },
      ),
    );
  }

  BottomBarItem buildSalomonBottomBarItem({
    bool isSelected = true,
    required String imagePath,
  }) {
    return BottomBarItem(
      selectedColor: AppColors.primaryColor,unSelectedColor:AppColors.blackColor,
      backgroundColor: AppColors.primaryColor,
      icon: SvgPicture.asset(fit: BoxFit.fill,
        imagePath,
        width: 20.w,
        height: 20.h,
        color: isSelected ? AppColors.primaryColor : AppColors.blackColor,
      ),
      title: Icon(Icons.minimize_rounded, color: isSelected ? AppColors.primaryColor : AppColors.blackColor)
    );
  }
}