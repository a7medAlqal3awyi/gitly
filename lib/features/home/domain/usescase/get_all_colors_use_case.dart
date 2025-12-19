import 'package:dartz/dartz.dart';
import 'package:giftly/core/base_use_case/base_use_case.dart';
import 'package:giftly/core/error/failure.dart';
import 'package:giftly/features/home/domain/entites/color_size_entity.dart';
import 'package:giftly/features/home/domain/entites/product_entity.dart';

import '../baserepository/home_base_repository.dart';

class GetAllColorsUseCase extends BaseUseCase<List<ColorSizeEntity>,NoParameters>{
  final   HomeBaseRepository homeBaseRepository;
  GetAllColorsUseCase(this.homeBaseRepository);
  @override
  Future<Either<Failure, List<ColorSizeEntity>>> call(NoParameters parameters)async  {
    return await homeBaseRepository.getAllColors();

  }
}