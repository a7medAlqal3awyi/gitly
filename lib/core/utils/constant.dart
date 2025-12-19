
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/core/utils/shared%20_pref.dart';

import '../../features/authentication/domain/entites/on_Boarding_model.dart';
import 'app_color.dart';

String extractFileName(String url) {
  return url.split('/').last;
}
String token = '';
bool onBoarding = false;
bool fingerPrint = false;
bool isLoginWithGoogle = false;
bool isSocialLogin = false;
bool isGetGift = false;
List<OnBoardingModel> boarding = [



  const OnBoardingModel(numberScreen: '1',
    image:ImagesPath.OnBoardingScreen1 ,
    body: 'اطبع بوستراتك الدعائية(بانر - فينيل  -\n كانفس - باك لايت - رول اب)  مع printd  \nو رسالتك هتوصل بكل وضوح ',
  ),
  const OnBoardingModel(numberScreen: '2',
    image:ImagesPath.OnBoardingScreen2 ,
    body: 'لعشاق تمييز العلامات التجارية والهدايا \n  -تشيرتات -مجات - ميديليات -كوسترات\n - هدايا - نوت بوك -  فينيل حراري',
  ),
  const OnBoardingModel(numberScreen: '3',
    image:ImagesPath.OnBoardingScreen3 ,
    body: 'ابعتلنا التصميم بتاعك وسيب الباقي\n علينا , أعلى خامات في الطباعه\n وأسعار تنافسية',
  ),

];


String imageApiUrl(image) =>
    'https://arkanzaman.com/admin-panel/public/$image';


// Route _createRoute(Widget widget) {
//   return PageRouteBuilder(
//     pageBuilder: (context, animation, secondaryAnimation) => widget,
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       // You can choose different types of animations here. This example uses a fade transition.
//       const begin = Offset(0.0, 1);
//       const end = Offset.zero;
//       const curve = Curves.slowMiddle;
//
//       var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
//
//       return SlideTransition(
//         position: animation.drive(tween),
//         child: child,
//       );
//     },
//     transitionDuration: const Duration(milliseconds: 500), // Adjust the duration as needed
//   );
// }
//
// void navigateTo(BuildContext context, Widget widget) {
//   Navigator.push(context, _createRoute(widget));
// }
//
// void navigateAndRemove(context, widget) => Navigator.pushAndRemoveUntil(
//     context, _createRoute(widget), (route) => false);
// void navigateAndReplacement(context, widget) => Navigator.pushReplacement(
//     context, _createRoute(widget), );
void navigateTo(context, widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

void navigateAndRemove(context, widget) => Navigator.pushAndRemoveUntil(
    context, MaterialPageRoute(builder: (context) => widget), (route) => false);

void navigateAndReplacement(context, widget) => Navigator.pushReplacement(
  context, MaterialPageRoute(builder: (context) => widget), );


void flutterToast({
  required context,
  required String message,
  required bool success,

}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.transparent,elevation: 0,
      content: Container(
          width: MediaQuery.sizeOf(context).width,
          margin: EdgeInsetsDirectional.all(16.r),
          padding: EdgeInsetsDirectional.all(16.r),
decoration: BoxDecoration(

          color:AppColors.blackColor50,borderRadius: BorderRadiusDirectional.circular(16.r)),

          child:Row (children: [
        (success == false)?Icon(Icons.remove_circle,color:AppColors.primaryColor):Icon(Icons.check_circle,color:AppColors.greenColor),SizedBox(width: 10.w,),
        Expanded(
          child: Text(maxLines: 3,
            message,
            style: Theme.of(context).textTheme.headlineSmall!.apply(
              fontSizeFactor: 1.sp,
              color: AppColors.whiteColor,
            ),
          ),
        ),SizedBox(width: 20.w,),
            GestureDetector(  onTap:(){          ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },child: Icon(Icons.cancel,color:AppColors.greyColor))
        
      ],) ),
    ));

Widget customAlertDialog({
  Widget? title,
  Widget? content,
  List<Widget>? actions,
  Color? backgroundColor,
  TextStyle? contentStyle,
}) =>
    AlertDialog(
      title: title,
      content: content,
      actions: actions,
      backgroundColor: backgroundColor,
      contentTextStyle: contentStyle,
    );

void signOut(context) {
  PreferenceUtils.removeData(SharedKeys.token).then((value) {
    if (value) {
      // navigateAndRemove(context, LoginScreen());
    }
  });
}
//
// Future<bool?> flutterToast({
//   required String message,
//   required bool success,
// }) =>
//     Fluttertoast.showToast(
//       msg: message,
//       toastLength: Toast.LENGTH_LONG,
//       gravity: ToastGravity.BOTTOM,
//       timeInSecForIosWeb: 1,
//       backgroundColor: (success == true) ? Colors.green : Colors.red,
//       textColor: Colors.white,
//       fontSize: 16.0.sp,
//     );

