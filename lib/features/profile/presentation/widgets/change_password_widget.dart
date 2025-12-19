import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:giftly/features/authentication/presentation/widgets/validation.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/app_string.dart';
import '../../../../core/utils/component_in_general.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/images_paths.dart';
import '../../../authentication/presentation/controller/auth_cubit.dart';
import '../controller/profile_cubit.dart';

class ChangePasswordWidget extends StatefulWidget {
  const ChangePasswordWidget({super.key});
  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController conFirmPasswordController =
      TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    newPasswordController.dispose();
    oldPasswordController.dispose();
    conFirmPasswordController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
       
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.whiteColor,
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0.h),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(onTap: (){Navigator.pop(context);},
                  child: Icon(
                    Icons.cancel,
                    color: AppColors.blackColor,
                    size: 25,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 120.w,
                  ),
                  child: Text(
                    'تغيير كلمة السر',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .apply(
                          fontSizeFactor: 1.sp,
                          color: AppColors.blackColor,
                        )
                        .copyWith(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(
                  height: 12.h,
                ),
                BlocProvider(
                  create: (context) => sl<AuthCubit>(),
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return CustomTextFormField(
                        validator: (value) {
                          String? error = passwordValidation(value);
                          return error;
                        },
                        controller: oldPasswordController,
                        hintText: "ادخل كلمة المرور القديمة",
                        obscureText: AuthCubit.get(context).isPassword,
                        type: TextInputType.text,
                        customPrefix: Padding(
                          padding: EdgeInsets.all(12.0.r),
                          child: SvgPicture.asset(ImagesPath.lock,
                              height: 24.h, width: 24.w),
                        ),
                        customSuffix: GestureDetector(
                          onTap: () {
                            AuthCubit.get(context).changePasswordVisibility();
                          },
                          child: AuthCubit.get(context).suffix,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 12.h,
                ),
                BlocProvider(
                  create: (context) => sl<AuthCubit>(),
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return CustomTextFormField(
                        validator: (value) {
                          String? error = passwordValidation(value);
                          return error;
                        },
                        controller: newPasswordController,
                        hintText: "ادخل كلمة المرور الجديدة",
                        obscureText: AuthCubit.get(context).isPassword,
                        type: TextInputType.text,
                        customPrefix: Padding(
                          padding: EdgeInsets.all(12.0.r),
                          child: SvgPicture.asset(ImagesPath.lock,
                              height: 24.h, width: 24.w),
                        ),
                        customSuffix: GestureDetector(
                          onTap: () {
                            AuthCubit.get(context).changePasswordVisibility();
                          },
                          child: AuthCubit.get(context).suffix,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 8.h,
                ),
                BlocProvider(
                  create: (context) => sl<AuthCubit>(),
                  child: BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return CustomTextFormField(
                        validator: (value) {
                          String? error = confirmPasswordValidation(
                              value, newPasswordController.text);
                          return error;
                        },
                        controller: conFirmPasswordController,
                        hintText: "اعادة كلمة المرور",
                        obscureText: AuthCubit.get(context).isPassword,
                        type: TextInputType.text,
                        customPrefix: Padding(
                          padding: EdgeInsets.all(12.0.r),
                          child: SvgPicture.asset(ImagesPath.lock,
                              height: 24.h, width: 24.w),
                        ),
                        customSuffix: GestureDetector(
                          onTap: () {
                            AuthCubit.get(context).changePasswordVisibility();
                          },
                          child: AuthCubit.get(context).suffix,
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 30.h,
                ),
                Row(
                  children: [
                    BlocProvider(
                      create: (context) => sl<ProfileCubit>(),
                      child: BlocConsumer<ProfileCubit, ProfileState>(
                        listener: (context, state) {
                          if (state is ChangePasswordSuccessState) {
                            flutterToast(
                                context: context,
                                message: "تم تغير كلمة مرور ",
                                success: true);
                          }
                          if (state is ChangePasswordErrorState) {
                            flutterToast(
                                context: context,
                                message: state.errorMessage,
                                success: false);
                          }
                          // TODO: implement listener
                        },
                        builder: (context, state) {
                          return CustomButton(
                            width: 150.w,
                            onTap: () {if (formkey.currentState!.validate()) {
                              ProfileCubit.get(context).changePassword(
                                  newPassword: newPasswordController.text,
                                  oldPassword: oldPasswordController.text,
                                  confirmPassword:
                                      conFirmPasswordController.text);}
                            },
                            isLoading: state is ChangePasswordLoadingState
                                ? false
                                : true,
                            text: 'تغيير',
                            color: AppColors.primaryColor,
                          );
                        },
                      ),
                    ),

                    Spacer(),
                    CustomButton(
                      width: 150.w,
                      onTap: () {
                        Navigator.pop(context);
                      },
                      isColor: false,
                      text: ' الغاء',
                      color: AppColors.whiteColor,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
