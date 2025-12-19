import 'package:giftly/core/services/services_locator.dart';
import 'package:giftly/core/theme/light_theme.dart';
import 'package:giftly/core/utils/app_string.dart';
import 'package:giftly/core/utils/bloc_observe.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/shared%20_pref.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/utils/dio_helper.dart';
import 'features/authentication/presentation/screens/on_Boarding_screen.dart';
import 'features/authentication/presentation/screens/welcome_screen.dart';
import 'features/home/presentation/screens/bottom_nav_screen.dart';

void main() async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  await DioHelper.init();
  ServicesLocator().init();
  await PreferenceUtils.init();
  Bloc.observer = MyBlocObserver();
  await ScreenUtil.ensureScreenSize();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  token = PreferenceUtils.getString(SharedKeys.token);
  onBoarding=  PreferenceUtils.getBool(SharedKeys.onBoarding);
  print(onBoarding);
  print(token);

  Widget widget;
  (onBoarding == false)
      ? widget = const OnBoardingScreen()
      : (token == '')
      ? widget = WelcomeScreen()
      : widget = BottomNavScreen(currentIndex: 0, );
  runApp(
    MyApp(widgetStart:widget),

  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key, this.widgetStart});
  final Widget? widgetStart;
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (BuildContext context, Widget? child) {
          return MaterialApp(theme:lightTheme,
            title: AppString.appName,
            debugShowCheckedModeBanner: false,
            locale: Locale('ar'),
            localizationsDelegates: [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: [
              Locale(
                'ar',
              ),  ],
            home: widgetStart,);
        });
  }
}
