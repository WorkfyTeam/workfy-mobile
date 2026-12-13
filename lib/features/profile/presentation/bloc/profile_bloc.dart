import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/auth/domain/entities/business_profile_entity.dart';
import 'package:workbridge/features/complete_profile_details/domain/repositories/profile_repository.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _profileRepository;

  ProfileBloc(this._profileRepository) : super(const ProfileInitial()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<UpdateSeekerBioEvent>(_onUpdateSeekerBio);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(const ProfileLoading());
    final role = event.role ?? Role.jobSeeker;

    if (role == Role.homeowner) {
      emit(ProfileLoaded(role: role));
      return;
    }

    if (role == Role.businessOwner) {
      final result = await _profileRepository.getBusinessProfile();
      result.fold(
        (failure) => emit(ProfileFailure(failure)),
        (businessProfile) =>
            emit(ProfileLoaded(businessProfile: businessProfile, role: role)),
      );
    } else {
      final result = await _profileRepository.getSeekerProfile();
      result.fold(
        (failure) => emit(ProfileFailure(failure)),
        (seekerProfile) =>
            emit(ProfileLoaded(seekerProfile: seekerProfile, role: role)),
      );
    }
  }

  Future<void> _onUpdateSeekerBio(
    UpdateSeekerBioEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final currentState = state;
    Role role = Role.jobSeeker;
    BusinessProfileEntity? businessProfile;

    if (currentState is ProfileLoaded) {
      role = currentState.role;
      businessProfile = currentState.businessProfile;
    }

    emit(const ProfileLoading());
    final result = await _profileRepository.updateSeekerProfile(bio: event.bio);
    result.fold(
      (failure) => emit(ProfileFailure(failure)),
      (updatedSeeker) => emit(
        ProfileLoaded(
          seekerProfile: updatedSeeker,
          businessProfile: businessProfile,
          role: role,
        ),
      ),
    );
  }
}
