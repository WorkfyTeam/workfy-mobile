import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileLoaded extends ProfileState {
  final SeekerProfileEntity? seekerProfile;
  final BusinessProfileEntity? businessProfile;
  final Role role;

  const ProfileLoaded({
    this.seekerProfile,
    this.businessProfile,
    required this.role,
  });

  @override
  List<Object?> get props => [seekerProfile, businessProfile, role];
}

class ProfileFailure extends ProfileState {
  final Failure failure;

  const ProfileFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
