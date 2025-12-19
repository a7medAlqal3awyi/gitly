import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_color.dart';
MaterialColor primarySwatch = const MaterialColor(

  0xff80172B, // The primary value of the color, which is black in this case
  <int, Color>{
    50: Color(0xff01060B), // You can define shades of black if needed
    100: Color(0xff01060B),
    200:Color(0xff01060B),
    300: Color(0xff01060B),
    400:Color(0xff01060B),
    500:Color(0xff01060B),
    600: Color(0xff01060B),
    700:Color(0xff01060B),
    800: Color(0xff01060B),
    900:Color(0xff01060B),
  },
);

ThemeData lightTheme = ThemeData(
  primaryColor: AppColors.primaryColor,
  useMaterial3: false,
  primarySwatch: primarySwatch,
  highlightColor: AppColors.blackColor,
  focusColor: AppColors.blackColor,


  scaffoldBackgroundColor: AppColors.whiteColor,
  appBarTheme: AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: AppColors.secondaryColor,
    titleTextStyle: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.blackColor,
      ),
    ),

    iconTheme: IconThemeData(
      color: AppColors.whiteColor,
      size: 20.r,
    ),
  ),
  textTheme: TextTheme(
    // FontWeight.w100: Thin
    // FontWeight.w200: Extra Light
    // FontWeight.w300: Light
    // FontWeight.w400: Regular (Normal)
    // FontWeight.w500: Medium
    // FontWeight.w600: Semi Bold
    // FontWeight.w700: Bold
    // FontWeight.w800: Extra Bold
    // FontWeight.w900: Black (Heavy)


    labelSmall: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.primaryTextColor,

      ),
    ),


    bodyMedium: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryTextColor,
      ),
    ),
    labelLarge: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,

      ),
    ),



    titleSmall: GoogleFonts.poppins(
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.blackColor,
      ),
    ),


    labelMedium: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.redColor,

      ),
    ),


    bodySmall: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,

      ),
    ),



    displayLarge:GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.whiteColor,

      ),
    ),




    headlineSmall: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.secondaryColor,
      ),
    ),



    headlineLarge: GoogleFonts.poppins(
      textStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.whiteColor,
      ),
    ),




    bodyLarge:GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.secondaryColor,

      ),
    ),










    //Todo:end font w500 from 12 to 24
    //Todo:start random font weight from 12 to 24
    // done

    // done
    displaySmall: GoogleFonts.inter(
      textStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.whiteColor,
      ),
    ),
    //done
    displayMedium: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.blackColor,
      ),
    ),
    //done

    //done
    titleLarge: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.whiteColor,
      ),
    ),
    //done

    //done
    headlineMedium: GoogleFonts.almarai(
      textStyle: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: AppColors.whiteColor,
      ),
    ),
    //done





  ),
  iconTheme: IconThemeData(
    color: AppColors.whiteColor,
    size: 20.r,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    // backgroundColor: AppColors.whiteColor,
    //   elevation: 5,
    unselectedIconTheme: IconThemeData(
      size: 14.r,
    ),
    selectedIconTheme: IconThemeData(
      size: 14.r,
    ),
    //   unselectedIconTheme: IconThemeData(
    //     color: AppColors.colorIconButtonNavBar,
    //     size: 20,
    //   ),
    elevation: 8,
    selectedItemColor: AppColors.primaryColor,
    selectedLabelStyle: GoogleFonts.almarai(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.primaryColor,

    ),
    unselectedLabelStyle: GoogleFonts.almarai(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.secondaryColor,
    ),
    unselectedItemColor: AppColors.secondaryColor,

  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      shape: MaterialStateProperty.resolveWith((_) {
        return RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        );
      }),
      animationDuration: const Duration(milliseconds: 2000),
      overlayColor: MaterialStateProperty.resolveWith(
              (states) => AppColors.primaryColor),

      foregroundColor: MaterialStateProperty.resolveWith((states) {
        return AppColors.whiteColor;
      }),
      backgroundColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.pressed)) {
          return AppColors.primaryColor;
        }
        return AppColors.primaryColor;
      }),
    ),
  ),
);
