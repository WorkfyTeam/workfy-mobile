import 'package:workbridge/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.email,
    required super.role,
    super.avatarUrl,
    super.phone,
    super.bio,
    super.location,
    super.experience,
    super.companyName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'] is Map<String, dynamic>
        ? json['user'] as Map<String, dynamic>
        : json;

    return UserModel(
      id: (userJson['id'] ?? '').toString(),
      firstName: (userJson['firstName'] ?? userJson['firstname'] ?? '')
          .toString(),
      lastName: (userJson['lastName'] ?? userJson['lastname'] ?? '').toString(),
      email: (userJson['email'] ?? '').toString(),
      role: (userJson['role'] ?? 'job_seeker').toString(),
      avatarUrl: userJson['avatarUrl'] as String?,
      phone: userJson['phone'] as int?,
      bio: userJson['bio'] as String?,
      location: userJson['location'] as String?,
      experience: userJson['experience'] is int
          ? userJson['experience'] as int
          : int.tryParse(userJson['experience']?.toString() ?? ''),
      companyName: userJson['companyName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'role': role,
      'avatarUrl': avatarUrl,
      'phone': phone,
      'bio': bio,
      'location': location,
      'experience': experience,
      'companyName': companyName,
    };
  }

  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? role,
    String? avatarUrl,
    int? phone,
    String? bio,
    String? location,
    int? experience,
    String? companyName,
  }) {
    return UserModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phone: phone ?? this.phone,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      experience: experience ?? this.experience,
      companyName: companyName ?? this.companyName,
    );
  }
}
