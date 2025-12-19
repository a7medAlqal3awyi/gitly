import '../../domain/entites/address_entity.dart';

class AddressModel extends AddressEntity {
  AddressModel(
      {required super.id,
      required super.fullName,
      required super.phoneNumber,
      required super.region,
      required super.cityId,
      required super.city,
      required super.country,
      required super.addressDetails});

  factory AddressModel.fromJson(Map<String, dynamic> Json) {
    return AddressModel(
        id: Json['id'],
        fullName: Json['fullName'],
        cityId: Json['cityId'],
        phoneNumber: Json['phoneNumber'],
        region: Json['region'],
        city: Json["city"],
        country: Json["country"],
        addressDetails: Json["addressDetails"]);
  }
}
