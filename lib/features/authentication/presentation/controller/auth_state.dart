part of 'auth_cubit.dart';

@immutable

abstract class AuthState {}

class AuthInitial extends AuthState {}

class ChangePasswordState extends AuthState {}
class LoginLoadingState extends AuthState {}
class LoginErrorState extends AuthState {
  final String errorMessage;

  LoginErrorState(this.errorMessage);
}
class LoginSuccessState extends AuthState {
final   UserDataEntity userDataEntity;
  LoginSuccessState(this.userDataEntity);
}


class RegisterLoadingState extends AuthState {}
class RegisterErrorState extends AuthState {
  final String errorMessage;

  RegisterErrorState(this.errorMessage);
}
class RegisterSuccessState extends AuthState {
  final   UserDataEntity userDataEntity;
  RegisterSuccessState(this.userDataEntity);
}


class ForgetPasswordLoadingState extends AuthState {}
class ForgetPasswordErrorState extends AuthState {
  final String errorMessage;

  ForgetPasswordErrorState(this.errorMessage);
}
class ForgetPasswordSuccessState extends AuthState {
  final   UserDataEntity userDataEntity;
  ForgetPasswordSuccessState(this.userDataEntity);
}




class VerifyCodeLoadingState extends AuthState {}
class VerifyCodeErrorState extends AuthState {
  final String errorMessage;

  VerifyCodeErrorState(this.errorMessage);
}
class VerifyCodeSuccessState extends AuthState {
  final   UserDataEntity userDataEntity;
  VerifyCodeSuccessState(this.userDataEntity);
}





class ResendCodeLoadingState extends AuthState {}
class ResendCodeErrorState extends AuthState {
  final String errorMessage;

  ResendCodeErrorState(this.errorMessage);
}
class ResendCodeSuccessState extends AuthState {
  final   UserDataEntity userDataEntity;
  ResendCodeSuccessState(this.userDataEntity);
}



class ResetPasswordLoadingState extends AuthState {}
class ResetPasswordErrorState extends AuthState {
  final String errorMessage;

  ResetPasswordErrorState(this.errorMessage);
}
class ResetPasswordSuccessState extends AuthState {
  final   UserDataEntity userDataEntity;
  ResetPasswordSuccessState(this.userDataEntity);
}