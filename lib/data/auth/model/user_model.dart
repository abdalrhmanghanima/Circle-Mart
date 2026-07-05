import 'package:circle_mart_app/data/auth/model/city_model.dart';
import 'package:circle_mart_app/domain/auth/entity/user_entity.dart';
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.phoneCode,
    required super.phone,
    super.image,
    required super.points,
    super.invitationCode,
    required super.cityId,
    required super.city,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      phoneCode: json['phone_code'] ?? '',
      phone: json['phone'] ?? '',
      image: json['image'],
      points: json['points'] ?? 0,
      invitationCode: json['invitation_code'],
      cityId: json['city_id'] ?? 0,
      city: CityModel.fromJson(json['city'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'phone_code': phoneCode,
      'phone': phone,
      'image': image,
      'points': points,
      'invitation_code': invitationCode,
      'city_id': cityId,
      'city': (city as CityModel).toJson(),
    };
  }
}