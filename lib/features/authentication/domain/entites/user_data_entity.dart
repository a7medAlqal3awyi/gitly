import 'package:equatable/equatable.dart';

class UserDataEntity extends Equatable {
  final String ?userName;
  final bool ?status;
  final String ?email;
  final String ?token;
  final String ?message;
  final String ?image;
  final String ?phoneNumber;
  final dynamic? id;
  final String? filePath;


  const UserDataEntity({

    required this.status,
    required this.filePath,
    required this.id,
    required this.message,
    required this.userName, required this.email, required this.token, required this.phoneNumber, required this.image});

  @override
  List<Object?> get props =>
      [
        userName,
        status,
        email,
        token,
        message,
        image,
        phoneNumber,
        id,
        filePath,
      ];

}