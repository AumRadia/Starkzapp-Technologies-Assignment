import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  @JsonKey(name: 'login')
  final LoginInfo login;
  
  @JsonKey(name: 'name')
  final NameInfo name;
  
  @JsonKey(name: 'email')
  final String email;
  
  @JsonKey(name: 'dob')
  final DobInfo dob;
  
  @JsonKey(name: 'location')
  final LocationInfo location;
  
  @JsonKey(name: 'picture')
  final PictureInfo picture;
  
  @JsonKey(name: 'phone')
  final String phone;

  const UserModel({
    required this.login,
    required this.name,
    required this.email,
    required this.dob,
    required this.location,
    required this.picture,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserEntity toEntity() {
    return UserEntity(
      id: login.uuid,
      firstName: name.first,
      lastName: name.last,
      email: email,
      pictureUrl: picture.large,
      age: dob.age,
      city: location.city,
      country: location.country,
      phone: phone,
      isLiked: false, 
    );
  }
}

@JsonSerializable()
class LoginInfo {
  @JsonKey(name: 'uuid')
  final String uuid;

  const LoginInfo({required this.uuid});

  factory LoginInfo.fromJson(Map<String, dynamic> json) => _$LoginInfoFromJson(json);
  Map<String, dynamic> toJson() => _$LoginInfoToJson(this);
}

@JsonSerializable()
class NameInfo {
  @JsonKey(name: 'first')
  final String first;
  
  @JsonKey(name: 'last')
  final String last;

  const NameInfo({
    required this.first,
    required this.last,
  });

  factory NameInfo.fromJson(Map<String, dynamic> json) => _$NameInfoFromJson(json);
  Map<String, dynamic> toJson() => _$NameInfoToJson(this);
}

@JsonSerializable()
class DobInfo {
  @JsonKey(name: 'age')
  final int age;

  const DobInfo({required this.age});

  factory DobInfo.fromJson(Map<String, dynamic> json) => _$DobInfoFromJson(json);
  Map<String, dynamic> toJson() => _$DobInfoToJson(this);
}

@JsonSerializable()
class LocationInfo {
  @JsonKey(name: 'city')
  final String city;
  
  @JsonKey(name: 'country')
  final String country;

  const LocationInfo({
    required this.city,
    required this.country,
  });

  factory LocationInfo.fromJson(Map<String, dynamic> json) => _$LocationInfoFromJson(json);
  Map<String, dynamic> toJson() => _$LocationInfoToJson(this);
}

@JsonSerializable()
class PictureInfo {
  @JsonKey(name: 'large')
  final String large;

  const PictureInfo({required this.large});

  factory PictureInfo.fromJson(Map<String, dynamic> json) => _$PictureInfoFromJson(json);
  Map<String, dynamic> toJson() => _$PictureInfoToJson(this);
}
