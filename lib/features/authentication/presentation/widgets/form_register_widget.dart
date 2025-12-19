import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/widgets/validation.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_string.dart';
import '../controller/auth_cubit.dart';

class FormRegisterWidget extends StatelessWidget {
  const FormRegisterWidget(
      {super.key,
      required this.emailController,
      required this.passwordController,
      required this.userNameController,
      required this.phoneController,
      required this.conFirmPasswordController});
  final TextEditingController emailController;
  final TextEditingController userNameController;
  final TextEditingController passwordController;
  final TextEditingController phoneController;
  final TextEditingController conFirmPasswordController;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          hintText: AppString.userName,
          controller: userNameController,
          obscureText: false,
          type: TextInputType.text,
          validator: (value) {
            String? error = usernameValidation(value);
            return error;
          },
          customPrefix: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(ImagesPath.user, height: 24.h, width: 24.w),
          ),
        ),
        SizedBox(
          height: 17.h,
        ),
        CustomTextFormField(
          validator: (value) {
            String? error = emailValidation(value);
            return error;
          },
          hintText: AppString.email,
          controller: emailController,
          obscureText: false,
          type: TextInputType.text,
          customPrefix: Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                SvgPicture.asset(ImagesPath.email, height: 24.h, width: 24.w),
          ),
        ),
        SizedBox(
          height: 22.h,
        ),
        CustomTextFormField(
          hintText: AppString.numberPhone,
          controller: phoneController,
          obscureText: false,
          type: TextInputType.text,
          validator: (value) {
            String? error = phoneValidation(value);
            return error;
          },
          customPrefix: Padding(
            padding: const EdgeInsets.all(8.0),
            child:
                SvgPicture.asset(ImagesPath.phone, height: 24.h, width: 24.w),
          ),
        ),
        SizedBox(
          height: 22.h,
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

                controller: passwordController,
                hintText: AppString.password,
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
          height: 22.h,
        ),
        BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              return CustomTextFormField(
                validator: (value) {
                  String? error =
                      confirmPasswordValidation(value, passwordController.text);
                  return error;
                },
                controller: conFirmPasswordController,
                hintText: AppString.conFirmPassword,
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
      ],
    );
  }
}
