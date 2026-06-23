import 'package:circle_mart_app/data/auth/model/city_model.dart';
import 'package:circle_mart_app/domain/auth/entity/user_entity.dart';
class UserModel {
  final int id;
  final String firstName;
  final String lastName;
  final String phoneCode;
  final String phone;
  final String? image;
  final int points;
  final String? invitationCode;
  final int cityId;
  final CityModel city;

  UserModel({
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
      'city': city.toJson(),
    };
  }
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      firstName: firstName,
      lastName: lastName,
      phoneCode: phoneCode,
      phone: phone,
      image: image,
      points: points,
      invitationCode: invitationCode,
      cityId: cityId,
      city: city,
    );
  }
}