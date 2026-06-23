import 'package:circle_mart_app/domain/auth/entity/city_entity.dart';

class UserEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String phoneCode;
  final String phone;
  final String? image;
  final int points;
  final String? invitationCode;
  final int cityId;
  final CityEntity city;

  const UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phoneCode,
    required this.phone,
    this.image,
    required this.points,
    this.invitationCode,
    required this.cityId,
    required this.city,
  });
}