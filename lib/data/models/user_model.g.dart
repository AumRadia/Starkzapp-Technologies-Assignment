// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  login: LoginInfo.fromJson(json['login'] as Map<String, dynamic>),
  name: NameInfo.fromJson(json['name'] as Map<String, dynamic>),
  email: json['email'] as String,
  dob: DobInfo.fromJson(json['dob'] as Map<String, dynamic>),
  location: LocationInfo.fromJson(json['location'] as Map<String, dynamic>),
  picture: PictureInfo.fromJson(json['picture'] as Map<String, dynamic>),
  phone: json['phone'] as String,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'login': instance.login,
  'name': instance.name,
  'email': instance.email,
  'dob': instance.dob,
  'location': instance.location,
  'picture': instance.picture,
  'phone': instance.phone,
};

LoginInfo _$LoginInfoFromJson(Map<String, dynamic> json) =>
    LoginInfo(uuid: json['uuid'] as String);

Map<String, dynamic> _$LoginInfoToJson(LoginInfo instance) => <String, dynamic>{
  'uuid': instance.uuid,
};

NameInfo _$NameInfoFromJson(Map<String, dynamic> json) =>
    NameInfo(first: json['first'] as String, last: json['last'] as String);

Map<String, dynamic> _$NameInfoToJson(NameInfo instance) => <String, dynamic>{
  'first': instance.first,
  'last': instance.last,
};

DobInfo _$DobInfoFromJson(Map<String, dynamic> json) =>
    DobInfo(age: (json['age'] as num).toInt());

Map<String, dynamic> _$DobInfoToJson(DobInfo instance) => <String, dynamic>{
  'age': instance.age,
};

LocationInfo _$LocationInfoFromJson(Map<String, dynamic> json) => LocationInfo(
  city: json['city'] as String,
  country: json['country'] as String,
);

Map<String, dynamic> _$LocationInfoToJson(LocationInfo instance) =>
    <String, dynamic>{'city': instance.city, 'country': instance.country};

PictureInfo _$PictureInfoFromJson(Map<String, dynamic> json) =>
    PictureInfo(large: json['large'] as String);

Map<String, dynamic> _$PictureInfoToJson(PictureInfo instance) =>
    <String, dynamic>{'large': instance.large};
