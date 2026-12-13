import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/features/complete_profile_details/domain/repositories/profile_repository.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_event.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_state.dart';

class CompleteProfileBloc
    extends Bloc<CompleteProfileEvent, CompleteProfileState> {
  final ProfileRepository _profileRepository;

  CompleteProfileBloc(this._profileRepository)
    : super(const CompleteProfileInitial()) {
    on<FetchSkillsRequested>(_onFetchSkillsRequested);
    on<UpdateSeekerProfileRequested>(_onUpdateSeekerProfileRequested);
    on<UpdateBusinessProfileRequested>(_onUpdateBusinessProfileRequested);
    on<UploadDocumentRequested>(_onUploadDocumentRequested);
  }

  Future<void> _onFetchSkillsRequested(
    FetchSkillsRequested event,
    Emitter<CompleteProfileState> emit,
  ) async {
    emit(const CompleteProfileLoading());
    final result = await _profileRepository.getSkills(category: event.category);
    result.fold(
      (failure) => emit(CompleteProfileFailure(failure)),
      (skills) => emit(SkillsLoaded(skills)),
    );
  }

  Future<void> _onUpdateSeekerProfileRequested(
    UpdateSeekerProfileRequested event,
    Emitter<CompleteProfileState> emit,
  ) async {
    emit(const CompleteProfileLoading());
    final result = await _profileRepository.updateSeekerProfile(
      location: event.location,
      jobPreferences: event.jobPreferences,
      skillIds: event.skillIds,
    );
    result.fold(
      (failure) => emit(CompleteProfileFailure(failure)),
      (seekerProfile) => emit(SeekerProfileUpdated(seekerProfile)),
    );
  }

  Future<void> _onUpdateBusinessProfileRequested(
    UpdateBusinessProfileRequested event,
    Emitter<CompleteProfileState> emit,
  ) async {
    emit(const CompleteProfileLoading());
    final result = await _profileRepository.updateBusinessProfile(
      businessName: event.businessName,
      industry: event.industry,
      location: event.location,
    );
    result.fold(
      (failure) => emit(CompleteProfileFailure(failure)),
      (businessProfile) => emit(BusinessProfileUpdated(businessProfile)),
    );
  }

  Future<void> _onUploadDocumentRequested(
    UploadDocumentRequested event,
    Emitter<CompleteProfileState> emit,
  ) async {
    emit(const CompleteProfileLoading());
    final result = await _profileRepository.uploadDocument(
      documentType: event.documentType,
      filePath: event.filePath,
    );
    result.fold(
      (failure) => emit(CompleteProfileFailure(failure)),
      (document) => emit(DocumentUploaded(document)),
    );
  }
}
