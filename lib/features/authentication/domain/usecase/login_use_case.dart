import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/authentication/domain/entites/user_data_entity.dart';

import '../base_repository/auth_base_repository.dart';

class LoginUseCase extends BaseUseCase<UserDataEntity,Map<String,dynamic>>{
  AuthBaseRepository authBaseRepository;
  LoginUseCase(this.authBaseRepository);

  @override
  Future<Either<Failure, UserDataEntity>> call(Map<String, dynamic> parameters)async {
    return await authBaseRepository.login(parameters);
  }
}