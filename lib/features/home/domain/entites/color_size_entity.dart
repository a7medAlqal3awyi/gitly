import 'package:equatable/equatable.dart';

class ColorSizeEntity extends Equatable {
  final String ?size;
  final String? hexCode;

  ColorSizeEntity({required this.size, required this.hexCode});

  @override
  List<Object?> get props => [size, hexCode];
}