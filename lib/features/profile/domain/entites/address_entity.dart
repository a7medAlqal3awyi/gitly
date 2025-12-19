import 'package:equatable/equatable.dart';

class AddressEntity extends Equatable {
  final int? id;
  final int? cityId;
  final String? fullName;
  final String? phoneNumber;
  final String? region;
  final String? city;
  final String? country;
  final String? addressDetails;

  const AddressEntity(
      {required this.id, required this.fullName, required this.phoneNumber,required this.cityId, required this.region, required this.city, required this.country, required this.addressDetails});

  @override
  List<Object?> get props =>
      [id, fullName, phoneNumber, region, city, country, addressDetails,cityId];

}
