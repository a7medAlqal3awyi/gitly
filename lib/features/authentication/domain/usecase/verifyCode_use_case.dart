import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';

import '../base_repository/auth_base_repository.dart';
import '../entites/user_data_entity.dart';

class VerifyCodeUseCase extends BaseUseCase<UserDataEntity,Map<String,dynamic>>{
  AuthBaseRepository authBaseRepository;
  VerifyCodeUseCase(this.authBaseRepository);
  @override
  Future<Either<Failure, UserDataEntity>> call(Map<String, dynamic> parameters)async {
    return await authBaseRepository.verifyCode(parameters);
  }

}