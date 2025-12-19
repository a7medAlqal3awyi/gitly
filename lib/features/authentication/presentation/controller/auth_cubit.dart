import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';
import 'package:giftly/features/authentication/domain/usecase/register_use_case.dart';

import '../../../../core/utils/app_color.dart';
import '../../../../core/utils/constant.dart';
import '../../../../core/utils/shared _pref.dart';
import '../../domain/usecase/forget_password_use_case.dart';
import '../../domain/usecase/login_use_case.dart';
import '../../domain/usecase/resend_code_use_case.dart';
import '../../domain/usecase/reset_password_use_case.dart';
import '../../domain/usecase/verifyCode_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.resetPasswordUseCase,this.resendCodeUseCase,this.loginUseCase ,this.registerUseCase,this.forgetPasswordUseCase,this.verifyCodeUseCase) : super(AuthInitial());
  static AuthCubit get(context) => BlocProvider.of(context);

  Icon  suffix = Icon(Icons.visibility_off_rounded,color:AppColors.color919191);
  bool isPassword = true;
  void changePasswordVisibility() {
    isPassword = !isPassword;
    suffix = isPassword ? Icon(Icons.visibility_off_rounded,color:AppColors.color919191) : Icon(Icons.visibility,color:AppColors.color919191);
    emit(ChangePasswordState());
  }

  LoginUseCase loginUseCase;
  FutureOr<void>login({required String emailOrUserName,required String password })async{
    emit(LoginLoadingState());

    final data=await loginUseCase({
      "emailOrUserName": emailOrUserName,
      "password": password
    });
    data.fold((l){
      emit(LoginErrorState(l.message));
    }, (r){PreferenceUtils.setString(SharedKeys.token, r.token!);
    token = r.token!;
      emit(LoginSuccessState(r));
    });
  }
  RegisterUseCase registerUseCase;
  FutureOr<void>register({
    required String email,
    required String password ,
    required String confirmPassword ,
    required String phone ,
    required String userName ,
  })async{
    emit(RegisterLoadingState());
    final data=await registerUseCase({
      "confirmPassword": confirmPassword,
      "email": email,
      "password": password,
      "phoneNumber": phone,
      "userName": userName
    });
    data.fold((l){
      print(l);
      emit(RegisterErrorState(l.message));
    }, (r){
      PreferenceUtils.setString(SharedKeys.token, r.token!);
    token = r.token!;
      emit(RegisterSuccessState(r));
    });
  }

  ForgetPasswordUseCase forgetPasswordUseCase;
  FutureOr<void>forgetPassword({
    required String email,

  })async{
    emit(ForgetPasswordLoadingState());
    final data=await forgetPasswordUseCase({
      "email": email,
    });
    data.fold((l){
      print(l);
      emit(ForgetPasswordErrorState(l.message));
    }, (r){
      emit(ForgetPasswordSuccessState(r));
    });
  }

  VerifyCodeUseCase verifyCodeUseCase;
  FutureOr<void>verifyCode({
    required String email,
    required String code,

  })async{
    emit(VerifyCodeLoadingState());
    final data=await verifyCodeUseCase({
      "email": email,
      "code":code
    });
    data.fold((l){
      print(l);
      emit(VerifyCodeErrorState(l.message));
    }, (r){
      emit(VerifyCodeSuccessState(r));
    });
  }



  ResendCodeUseCase resendCodeUseCase;
  FutureOr<void>resendCode({
    required String email,

  })async{
    emit(ResendCodeLoadingState());
    final data=await resendCodeUseCase({
      "email": email,
    });
    data.fold((l){
      print(l);
      emit(ResendCodeErrorState(l.message));
    }, (r){
      emit(ResendCodeSuccessState(r));
    });
  }


  ResetPasswordUseCase resetPasswordUseCase;
  FutureOr<void>resetPassword({
    required String email,
    required String newPassword,
    required String confirmPassword,

  })async{
    emit(ResetPasswordLoadingState());
    final data=await resetPasswordUseCase({
      "email": email,
      "newPassword":newPassword,
      "confirmPassword":confirmPassword,
    });
    data.fold((l){
      print(l);
      emit(ResetPasswordErrorState(l.message));
    }, (r){
      emit(ResetPasswordSuccessState(r));
    });
  }
}
