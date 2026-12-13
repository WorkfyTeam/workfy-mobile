import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/repairs/data/models/repair_request_model.dart';
import 'package:workbridge/features/repairs/domain/repositories/repairs_repository.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_event.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_state.dart';

class RepairsBloc extends Bloc<RepairsEvent, RepairsState> {
  final RepairsRepository _repairsRepository;

  RepairsBloc(this._repairsRepository) : super(const RepairsInitial()) {
    on<LoadOpenRepairsEvent>(_onLoadOpenRepairs);
    on<LoadMyRepairsEvent>(_onLoadMyRepairs);
    on<LoadRepairDetailsEvent>(_onLoadRepairDetails);
    on<CreateRepairEvent>(_onCreateRepair);
    on<UpdateOrCancelRepairEvent>(_onUpdateOrCancelRepair);
    on<CancelRepairEvent>(_onCancelRepair);
    on<CompleteRepairEvent>(_onCompleteRepair);
    on<LoadRepairApplicantsEvent>(_onLoadRepairApplicants);
    on<ApplyToRepairEvent>(_onApplyToRepair);
    on<LoadMyRepairApplicationsEvent>(_onLoadMyRepairApplications);
    on<AcceptRepairApplicationEvent>(_onAcceptRepairApplication);
    on<RejectRepairApplicationEvent>(_onRejectRepairApplication);
    on<WithdrawRepairApplicationEvent>(_onWithdrawRepairApplication);
    on<SubmitRepairReviewEvent>(_onSubmitRepairReview);
    on<LoadUserReviewsEvent>(_onLoadUserReviews);
  }

  Future<void> _onLoadOpenRepairs(
    LoadOpenRepairsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getOpenRepairs(
      search: event.search,
      location: event.location,
      skillId: event.skillId,
      minBudget: event.minBudget,
      page: event.page,
      limit: event.limit,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repairs) => emit(
        OpenRepairsLoaded(
          repairs: repairs,
          searchQuery: event.search,
          locationFilter: event.location,
          skillIdFilter: event.skillId,
          minBudgetFilter: event.minBudget,
        ),
      ),
    );
  }

  Future<void> _onLoadMyRepairs(
    LoadMyRepairsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getMyRepairs(
      status: event.status,
      page: event.page,
      limit: event.limit,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repairs) => emit(
        MyRepairsLoaded(repairs: repairs, selectedStatusFilter: event.status),
      ),
    );
  }

  Future<void> _onLoadRepairDetails(
    LoadRepairDetailsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getRepairById(event.repairId);
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repair) => emit(RepairDetailsLoaded(repair)),
    );
  }

  Future<void> _onCreateRepair(
    CreateRepairEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.createRepair(
      title: event.title,
      description: event.description,
      location: event.location,
      skillId: event.skillId,
      budgetMin: event.budgetMin,
      budgetMax: event.budgetMax,
      contactPhone: event.contactPhone,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repair) => emit(RepairCreatedSuccess(repair)),
    );
  }

  Future<void> _onUpdateOrCancelRepair(
    UpdateOrCancelRepairEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final payload = RepairRequestModel.buildUpdateJson(
      title: event.title,
      description: event.description,
      location: event.location,
      skillId: event.skillId,
      budgetMin: event.budgetMin,
      budgetMax: event.budgetMax,
      contactPhone: event.contactPhone,
      status: event.status,
    );
    final result = await _repairsRepository.updateOrCancelRepair(
      event.repairId,
      payload,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repair) => emit(RepairUpdatedSuccess(repair)),
    );
  }

  Future<void> _onCancelRepair(
    CancelRepairEvent event,
    Emitter<RepairsState> emit,
  ) => _onUpdateOrCancelRepair(
    UpdateOrCancelRepairEvent(
      repairId: event.repairId,
      status: RepairStatus.cancelled,
    ),
    emit,
  );

  Future<void> _onCompleteRepair(
    CompleteRepairEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.completeRepair(event.repairId);
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (repair) => emit(RepairCompletedSuccess(repair)),
    );
  }

  Future<void> _onLoadRepairApplicants(
    LoadRepairApplicantsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getRepairApplicants(
      repairId: event.repairId,
      status: event.status,
      page: event.page,
      limit: event.limit,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (applicants) => emit(
        RepairApplicantsLoaded(
          repairId: event.repairId,
          applicants: applicants,
          selectedStatusFilter: event.status,
        ),
      ),
    );
  }

  Future<void> _onApplyToRepair(
    ApplyToRepairEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.applyToRepair(event.repairId);
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (application) => emit(
        RepairApplicationActionSuccess(
          message: 'Application submitted successfully',
          application: application,
        ),
      ),
    );
  }

  Future<void> _onLoadMyRepairApplications(
    LoadMyRepairApplicationsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getMyRepairApplications(
      status: event.status,
      page: event.page,
      limit: event.limit,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (applications) => emit(
        MyRepairApplicationsLoaded(
          applications: applications,
          selectedStatusFilter: event.status,
        ),
      ),
    );
  }

  Future<void> _onAcceptRepairApplication(
    AcceptRepairApplicationEvent event,
    Emitter<RepairsState> emit,
  ) async {
    final currentState = state;
    final result = await _repairsRepository.acceptRepairApplication(
      event.applicationId,
    );
    result.fold((failure) => emit(RepairsFailure(failure)), (updatedApp) {
      emit(
        RepairApplicationActionSuccess(
          message: 'Applicant accepted successfully',
          application: updatedApp,
        ),
      );
      if (currentState is RepairApplicantsLoaded) {
        final updatedList = currentState.applicants.map((app) {
          if (app.id == event.applicationId) {
            return app.copyWith(
              status: RepairApplicationStatus.accepted,
              decidedAt: updatedApp.decidedAt ?? DateTime.now(),
            );
          }
          if (app.status == RepairApplicationStatus.applied) {
            return app.copyWith(
              status: RepairApplicationStatus.rejected,
              decidedAt: updatedApp.decidedAt ?? DateTime.now(),
            );
          }
          return app;
        }).toList();
        emit(
          RepairApplicantsLoaded(
            repairId: currentState.repairId,
            applicants: updatedList,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      }
    });
  }

  Future<void> _onRejectRepairApplication(
    RejectRepairApplicationEvent event,
    Emitter<RepairsState> emit,
  ) async {
    final currentState = state;
    final result = await _repairsRepository.rejectRepairApplication(
      event.applicationId,
    );
    result.fold((failure) => emit(RepairsFailure(failure)), (updatedApp) {
      emit(
        RepairApplicationActionSuccess(
          message: 'Applicant rejected successfully',
          application: updatedApp,
        ),
      );
      if (currentState is RepairApplicantsLoaded) {
        final updatedList = currentState.applicants.map((app) {
          if (app.id == event.applicationId) {
            return app.copyWith(
              status: RepairApplicationStatus.rejected,
              decidedAt: updatedApp.decidedAt ?? DateTime.now(),
            );
          }
          return app;
        }).toList();
        emit(
          RepairApplicantsLoaded(
            repairId: currentState.repairId,
            applicants: updatedList,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      }
    });
  }

  Future<void> _onWithdrawRepairApplication(
    WithdrawRepairApplicationEvent event,
    Emitter<RepairsState> emit,
  ) async {
    final currentState = state;
    final result = await _repairsRepository.withdrawRepairApplication(
      event.applicationId,
    );
    result.fold((failure) => emit(RepairsFailure(failure)), (updatedApp) {
      emit(
        RepairApplicationActionSuccess(
          message: 'Application withdrawn successfully',
          application: updatedApp,
        ),
      );
      if (currentState is MyRepairApplicationsLoaded) {
        final updatedList = currentState.applications.map((app) {
          if (app.id == event.applicationId) {
            return app.copyWith(
              status: RepairApplicationStatus.withdrawn,
              decidedAt: updatedApp.decidedAt ?? DateTime.now(),
            );
          }
          return app;
        }).toList();
        emit(
          MyRepairApplicationsLoaded(
            applications: updatedList,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      }
    });
  }

  Future<void> _onSubmitRepairReview(
    SubmitRepairReviewEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.submitRepairReview(
      repairId: event.repairId,
      score: event.score,
      comment: event.comment,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (review) => emit(RepairReviewSubmittedSuccess(review)),
    );
  }

  Future<void> _onLoadUserReviews(
    LoadUserReviewsEvent event,
    Emitter<RepairsState> emit,
  ) async {
    emit(const RepairsLoading());
    final result = await _repairsRepository.getUserReviews(
      userId: event.userId,
      page: event.page,
      limit: event.limit,
    );
    result.fold(
      (failure) => emit(RepairsFailure(failure)),
      (summary) =>
          emit(UserReviewsLoaded(userId: event.userId, summary: summary)),
    );
  }
}
