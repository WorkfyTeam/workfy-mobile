import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.firstName,
    required super.lastName,
    required super.role,
    required super.isVerified,
    required super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'] is Map<String, dynamic>
        ? json['user'] as Map<String, dynamic>
        : json;

    final rawCreatedAt = userJson['createdAt'];
    final createdAtDate = rawCreatedAt != null
        ? DateTime.parse(rawCreatedAt.toString())
        : DateTime.now();

    return UserModel(
      id: (userJson['id'] ?? '').toString(),
      email: (userJson['email'] ?? '').toString(),
      firstName: (userJson['firstName'] ?? userJson['firstname'] ?? '')
          .toString(),
      lastName: (userJson['lastName'] ?? userJson['lastname'] ?? '').toString(),
      role: Role.fromJson(userJson['role']?.toString()),
      isVerified: userJson['isVerified'] as bool? ?? false,
      createdAt: createdAtDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'role': role.toJson(),
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    Role? role,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
