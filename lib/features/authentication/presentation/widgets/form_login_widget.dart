import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:giftly/core/utils/component_in_general.dart';
import 'package:giftly/core/utils/images_paths.dart';
import 'package:giftly/features/authentication/presentation/controller/auth_cubit.dart';
import 'package:giftly/features/authentication/presentation/widgets/validation.dart';

import '../../../../core/services/services_locator.dart';
import '../../../../core/utils/app_string.dart';
class FormLoginWidget extends StatelessWidget {
  const FormLoginWidget({super.key, required this.emailController, required this.passwordController});
 final  TextEditingController  emailController;
 final  TextEditingController  passwordController;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(hintText: "اسم المستخدم او البريد الإلكتروني",controller:emailController,
          obscureText: false,
          type: TextInputType.text,
          validator: (value) {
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
        SizedBox(height:22.h ,),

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
      ],
    );
  }
}
