import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/screens/forget_your_password_screen.dart';
import 'package:giftly/features/authentication/presentation/screens/register_screen.dart';
import 'package:giftly/features/authentication/presentation/widgets/login_with_facebook_or_google_widget.dart';
import 'package:giftly/features/authentication/presentation/widgets/text_onpressed_widget.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/shared _pref.dart';
import '../../../home/presentation/screens/bottom_nav_screen.dart';
import '../controller/auth_cubit.dart';
import '../widgets/form_login_widget.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView.builder(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            itemCount: 1,
            itemBuilder: (context, index) {
              return Form(
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 72.h,
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.symmetric(horizontal: 58.w),
                      child: SvgPicture.asset(ImagesPath.login,
                          height: 213.h, width: 236.w, fit: BoxFit.fill),
                    ),
                    SizedBox(
                      height: 25.h,
                    ),
                    FormLoginWidget(
                      emailController: emailController,
                      passwordController: passwordController,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    TextOnpressed(
                        text: "هل نسيت كلمة السر؟ ",
                        onTap: () {
                          navigateTo(context, ForgetYourPasswordScreen());
                        }),
                    SizedBox(
                      height: 69.h,
                    ),
                    BlocProvider(
  create: (context) => sl<AuthCubit>(),
  child: BlocConsumer<AuthCubit, AuthState>(
  listener: (context, state) {
    if(state is LoginSuccessState){
    token = PreferenceUtils.getString(SharedKeys.token);
    print(token);
    flutterToast(context: context, message: "تم تسجيل  الدخول بنجاح", success: true);

      navigateTo(context, BottomNavScreen(currentIndex: 0));


    }

    if(state is LoginErrorState){
      flutterToast(context: context, message: state.errorMessage, success: false);
    }
    // TODO: implement listener
  },
  builder: (context, state) {
    return CustomButton(isLoading:state is LoginLoadingState?false:true,
                      width: MediaQuery.sizeOf(context).width,
                      text: "تسجيل الدخول",
                      color: AppColors.primaryColor,
                      onTap: () {
                        if (formkey.currentState!.validate()) {
                          AuthCubit.get(context).login(emailOrUserName: emailController.text, password: passwordController.text);


                        }
                      },
                    );
  },
),
),
                    SizedBox(
                      height: 34.h,
                    ),
                    LoginWithFacebookOrGoogle(),
                    SizedBox(
                      height: 30.h,
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.only(start: 35.w),
                      child: Row(
                        children: [
                          Text(
                            "هل أنت مستخدم جديد؟",
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .apply(
                                  fontSizeFactor: 1.sp,
                                  color: AppColors.blackColor,
                                )
                                .copyWith(fontWeight: FontWeight.w700),
                          ),
                          TextOnpressed(
                              text: "   إنشاء حساب ",
                              onTap: () {
                                navigateTo(context, RegisterScreen());
                              }),
                        ],
                      ),
                    )
                  ],
                ),
              );
            }));
  }
}
