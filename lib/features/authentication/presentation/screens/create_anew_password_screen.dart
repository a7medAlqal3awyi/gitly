import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/screens/login_screen.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/constant.dart';
import '../../../home/presentation/screens/bottom_nav_screen.dart';
import '../controller/auth_cubit.dart';
class CreateAnewPasswordScreen extends StatefulWidget {
  const CreateAnewPasswordScreen({super.key, required this.email});
  final String email;
  @override
  State<CreateAnewPasswordScreen> createState() => _CreateAnewPasswordScreenState();
}
class _CreateAnewPasswordScreenState extends State<CreateAnewPasswordScreen> {
  final  TextEditingController  passwordController=TextEditingController();
  final  TextEditingController  conFirmPasswordController=TextEditingController();

  GlobalKey<FormState>formkey=GlobalKey<FormState>();
  @override
  void dispose() {
    passwordController.dispose();
    conFirmPasswordController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return   Scaffold(  appBar:   CustomAppBar(title: "انشاء كلمة مرور جديدة", context: context,leading: SizedBox()),

        body:ListView.builder(padding:EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            itemCount: 1,
            itemBuilder: (context,index) {
              return Form(key: formkey,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height:10.h ,),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 30.w),
                      child: SvgPicture.asset(ImagesPath.createPassword,height: 305.h,width: 274.w,fit:BoxFit.fill),
                    ),
                    SizedBox(height:25.h ,),


                    BlocProvider(
                      create: (context) => sl<AuthCubit>(),
                      child: BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          return CustomTextFormField(  validator: (value) {
                            if (value!.isEmpty) {
                              return AppString.fieldCannotEmpty;
                            }
                            return null;
                          },
                            controller: passwordController,
                            hintText: "كلمة المرور",
                            obscureText: AuthCubit.get(context).isPassword,
                            type: TextInputType.text,
                            customPrefix: Padding(
                              padding:  EdgeInsets.all(12.0.r),
                              child: SvgPicture.asset(ImagesPath.lock, height: 24.h, width: 24.w),
                            ),
                            customSuffix: GestureDetector(onTap: (){AuthCubit.get(context).changePasswordVisibility();},child:AuthCubit.get(context).suffix ,),
                          );
                        },
                      ),
                    ),
                    SizedBox(height:22.h ,),
                    BlocProvider(
                      create: (context) => sl<AuthCubit>(),
                      child: BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          return CustomTextFormField(  validator: (value) {
                            if (value!.isEmpty) {
                              return AppString.fieldCannotEmpty;
                            }
                            return null;
                          },
                            controller: conFirmPasswordController,
                            hintText: "اعادة كلمة المرور",
                            obscureText: AuthCubit.get(context).isPassword,
                            type: TextInputType.text,
                            customPrefix: Padding(
                              padding:  EdgeInsets.all(12.0.r),
                              child: SvgPicture.asset(ImagesPath.lock, height: 24.h, width: 24.w),
                            ),
                            customSuffix: GestureDetector(onTap: (){AuthCubit.get(context).changePasswordVisibility();},child:AuthCubit.get(context).suffix ,),
                          );
                        },
                      ),
                    ),

                    SizedBox(height:136.h ,),

                    BlocProvider(
                      create: (context) => sl<AuthCubit>(),
                      child: BlocConsumer<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is ResetPasswordSuccessState) {
                            flutterToast(
                                context: context,
                                message: "تم إنشاء كلمة مرور جديدة الآن يمكنك تسجيل الدخول",
                                success: true);navigateAndReplacement(context, LoginScreen());
                          }
                          if (state is ResetPasswordErrorState) {
                            flutterToast(
                                context: context,
                                message: state.errorMessage,
                                success: false);
                          }
                          // TODO: implement listener
                        },
  builder: (context, state) {
    return CustomButton(isLoading: state is ResetPasswordLoadingState?false:true,
                      width: MediaQuery.sizeOf(context).width,

                      text: "ارسال", color: AppColors.primaryColor,onTap: (){

                      if(formkey.currentState!.validate()){
              AuthCubit.get(context).resetPassword(email: widget.email, newPassword: passwordController.text, confirmPassword: conFirmPasswordController.text);
                      }

                    },);
  },
),
),

                  ],),
              );
            }
        )
    );
  }
}
