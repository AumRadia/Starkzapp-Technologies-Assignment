class UserEntity {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String pictureUrl;
  final int age;
  final String city;
  final String country;
  final String phone;
  final bool isLiked;

  UserEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.pictureUrl,
    required this.age,
    required this.city,
    required this.country,
    required this.phone,
    required this.isLiked,
  });

  String get fullName => '$firstName $lastName';

  UserEntity copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? pictureUrl,
    int? age,
    String? city,
    String? country,
    String? phone,
    bool? isLiked,
  }) {
    return UserEntity(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      pictureUrl: pictureUrl ?? this.pictureUrl,
      age: age ?? this.age,
      city: city ?? this.city,
      country: country ?? this.country,
      phone: phone ?? this.phone,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserEntity && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
