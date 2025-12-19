import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/core/utils/app_color.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/widgets/form_register_widget.dart';
import 'package:giftly/features/authentication/presentation/widgets/text_onpressed_widget.dart';
import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/shared _pref.dart';
import '../../../home/presentation/screens/bottom_nav_screen.dart';
import '../controller/auth_cubit.dart';
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController conFirmPasswordController =
      TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();


  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    userNameController.dispose();
    phoneController.dispose();
    conFirmPasswordController.dispose();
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
                      child: SvgPicture.asset(ImagesPath.Signup,
                          height: 232.h, width: 224.w, fit: BoxFit.fill),
                    ),
                    SizedBox(
                      height: 25.h,
                    ),
                    FormRegisterWidget(
                        emailController: emailController,
                        passwordController: passwordController,
                        userNameController: userNameController,
                        phoneController: phoneController,
                        conFirmPasswordController: conFirmPasswordController),
                    SizedBox(
                      height: 48.h,
                    ),
                    BlocProvider(
                      create: (context) => sl<AuthCubit>(),
                      child: BlocConsumer<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is RegisterSuccessState) {

                            flutterToast(
                                context: context,
                                message: "تم إنشاء الحساب بنجاح",
                                success: true);
                            token = PreferenceUtils.getString(SharedKeys.token);

                            navigateTo(
                                context, BottomNavScreen(currentIndex: 0));
                          }

                          if (state is RegisterErrorState) {
                            flutterToast(
                                context: context,
                                message: state.errorMessage,
                                success: false);
                          }
                          // TODO: implement listener
                        },
                        builder: (context, state) {
                          return CustomButton(
                            width: MediaQuery.sizeOf(context).width,
                            text: AppString.createNewAccount,
                            color: AppColors.primaryColor,
                            onTap: () {print(emailController.text);
                              if (formkey.currentState!.validate()) {
                                AuthCubit.get(context).register(
                                    email: emailController.text,
                                    password: passwordController.text,
                                    confirmPassword:
                                        conFirmPasswordController.text,
                                    phone: phoneController.text,
                                    userName: userNameController.text);
                              }
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(
                      height: 34.h,
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.only(start: 92.w),
                      child: TextOnpressed(
                          text: AppString.AreHaveAccount,
                          onTap: () {
                            Navigator.pop(context);
                          }),
                    ),
                    SizedBox(
                      height: 48.h,
                    ),
                  ],
                ),
              );
            }));
  }
}
