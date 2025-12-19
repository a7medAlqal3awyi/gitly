import '../../domain/entites/color_size_entity.dart';

class ColorSizeModel extends ColorSizeEntity {
  ColorSizeModel({required super.size, required super.hexCode});
  factory ColorSizeModel.fromJson(Map<String, dynamic> Json) {
    return ColorSizeModel(size: Json['size'], hexCode: Json['hexCode']);
  }
}
