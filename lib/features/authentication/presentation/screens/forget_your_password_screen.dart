import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/constant.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/controller/auth_cubit.dart';
import 'package:giftly/features/authentication/presentation/screens/verification_code_screen.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_string.dart';
class ForgetYourPasswordScreen extends StatefulWidget {
  const ForgetYourPasswordScreen({super.key});
  @override
  State<ForgetYourPasswordScreen> createState() => _ForgetYourPasswordScreenState();
}
class _ForgetYourPasswordScreenState extends State<ForgetYourPasswordScreen> {
  final  TextEditingController  emailController=TextEditingController();

  GlobalKey<FormState>formkey=GlobalKey<FormState>();
  @override
  void dispose() {
    emailController.dispose();
    // TODO: implement dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return   Scaffold(  appBar:   CustomAppBar(title: "هل نسيت كلمة السر؟", context: context ,leading: SizedBox()),

        body:ListView.builder(padding:EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            itemCount: 1,
            itemBuilder: (context,index) {
              return Form(key: formkey,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height:10.h ,),
                    Padding(
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 30.w),
                      child: SvgPicture.asset(ImagesPath.ForgotPassword,height: 305.h,width: 274.w,fit:BoxFit.fill),
                    ),
                    SizedBox(height:25.h ,),

                    CustomTextFormField(
                      hintText: "البريد الإلكتروني",controller:emailController,
                      obscureText: false,
                      type: TextInputType.text, validator: (value) {
                      if (value!.isEmpty) {
                        return AppString.fieldCannotEmpty;
                      }
                      return null;
                    },
                      customPrefix: Padding(
                        padding:  EdgeInsets.all(12.0.r),
                        child:
                        SvgPicture.asset(ImagesPath.email, height: 24.h, width: 24.w),
                      ),
                    ),


                    SizedBox(height:196.h ,),

                    BlocProvider(
  create: (context) => sl<AuthCubit>(),
  child: BlocConsumer<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is ForgetPasswordSuccessState) {
      flutterToast(
          context: context,
          message:"تم ارسال الرمز  علي البريد الالكتروني",
          success: true);
      navigateTo(context, VerificationCodeScreen(email: emailController.text,));

    }

    if (state is ForgetPasswordErrorState) {
      flutterToast(
          context: context,
          message: state.errorMessage,
          success: false);
    }
    // TODO: implement listener
  },
  builder: (context, state) {
    return CustomButton(isLoading: state is ForgetPasswordLoadingState?false:true,
                      width: MediaQuery.sizeOf(context).width,

                      text: "ارسال", color: AppColors.primaryColor,onTap: (){
                      if(formkey.currentState!.validate()){
                        AuthCubit.get(context).forgetPassword(email: emailController.text);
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
