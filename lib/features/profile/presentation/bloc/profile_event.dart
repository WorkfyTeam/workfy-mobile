import 'package:equatable/equatable.dart';
import 'package:workbridge/core/enums/enums.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {
  final Role? role;

  const LoadProfileEvent({this.role});

  @override
  List<Object?> get props => [role];
}

class UpdateSeekerBioEvent extends ProfileEvent {
  final String bio;

  const UpdateSeekerBioEvent(this.bio);

  @override
  List<Object?> get props => [bio];
}
