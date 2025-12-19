import '../../domain/entites/user_data_entity.dart';

class UserDataModel extends UserDataEntity {
  UserDataModel(
      {required super.status,
      required super.message,
      required super.userName,
      required super.email,
      required super.token,
      required super.image,
      required super.phoneNumber, required super.filePath, required super.id,
      });
  factory UserDataModel.fromJson(Map<String, dynamic> Json) {
    return UserDataModel(
      filePath:Json["filePath"],
        id:Json["id"] ,
        status: Json["status"],
        message: Json["message"],
        userName: Json["userName"],
        email: Json["email"],
        token: Json["token"],
      image: Json["image"],
      phoneNumber: Json["phoneNumber"],
    );
  }
}
