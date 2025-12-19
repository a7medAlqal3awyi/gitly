import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/screens/create_anew_password_screen.dart';
import 'package:giftly/features/authentication/presentation/widgets/pinput_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/constant.dart';
import '../controller/auth_cubit.dart';
class VerificationCodeScreen extends StatefulWidget {
  const VerificationCodeScreen({super.key, required this.email});
  final String email ;
  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}
class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  var formKey = GlobalKey<FormState>();
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final focusedBorderColor = Color(0xffE1E1E1);
  Color fillColor = Color.fromRGBO(0, 0, 0, 0.02);
  final borderColor = Color(0xffE1E1E1);
  final defaultPinTheme = PinTheme(
    width: 64.w,
    height: 64.h,
    textStyle: GoogleFonts.alexandria(
      fontSize: 20.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.blackColor,
    ),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.primaryColor, width: 2.w),
    ),
  );
  @override
  void dispose() {
    pinController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(title: "رمز التحقق", context: context,leading: SizedBox()),
        body: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 30.w),
                    child: SvgPicture.asset(ImagesPath.VerificationCode,
                        height: 270.h, width: 294.w, fit: BoxFit.fill),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  Text(
                    "تم ارسال رمز التحقق الي",
                    style: Theme.of(context).textTheme.bodyMedium!.apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.blackColor,
                        ),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  Text(
                    "Nadineah@gmail.com",
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.colorB7B7B7,
                        )
                        .copyWith(fontWeight: FontWeight.w400),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                    child: PinInPutWidget(
                      formKey: formKey,
                      pinController: pinController,
                      focusNode: focusNode,
                      defaultPinTheme: defaultPinTheme,
                      focusedBorderColor: focusedBorderColor,
                      fillColor: fillColor,
                    ),
                  ),

                  BlocProvider(
                    create: (context) => sl<AuthCubit>(),
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is ResendCodeSuccessState) {
                          flutterToast(
                              context: context,
                              message: " تم ارسال الرمز مجددا",
                              success: true);
                        }
                        if (state is ResendCodeErrorState) {
                          flutterToast(
                              context: context,
                              message: state.errorMessage,
                              success: false);
                        }
                        // TODO: implement listener
                      },
  builder: (context, state) {
    return GestureDetector(onTap: (){
      AuthCubit.get(context).resendCode(email: widget.email);
    },
                    child: Text(
                      "ارسال الرمز مجددا ؟",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!.apply(
                            fontSizeFactor: 1.sp,
                            color: AppColors.colorB7B7B7,
                          )
                          .copyWith(fontWeight: FontWeight.w400),
                    ),
                  );
  },
),
),
                  SizedBox(
                    height: 87.h,
                  ),
                  BlocProvider(
                    create: (context) => sl<AuthCubit>(),
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is VerifyCodeSuccessState) {
                          flutterToast(
                              context: context,
                              message: "يمكنك إنشاء كلمة مرور جديدة الآن",
                              success: true);
                          navigateTo(context, CreateAnewPasswordScreen(email:widget.email));
                        }
                        if (state is VerifyCodeErrorState) {
                          flutterToast(
                              context: context,
                              message: state.errorMessage,
                              success: false);
                        }
                        // TODO: implement listener
                      },
  builder: (context, state) {
    return CustomButton(
      isLoading: state is VerifyCodeLoadingState?false:true,
      width:MediaQuery.sizeOf(context).width ,
                    text: "ارسال",
                    color: AppColors.primaryColor,
                    onTap: () {

                      if (formKey.currentState!.validate()) {
                        AuthCubit.get(context).verifyCode(email: widget.email, code: pinController.text);
                      }
                    },
                  );
  },
),
),
                ],
              ),
            )));
  }
}
