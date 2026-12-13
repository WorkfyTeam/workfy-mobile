import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/features/applications/domain/repositories/applications_repository.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_event.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_state.dart';

class ApplicationsBloc extends Bloc<ApplicationsEvent, ApplicationsState> {
  final ApplicationsRepository _applicationsRepository;

  ApplicationsBloc(this._applicationsRepository)
    : super(const ApplicationsInitial()) {
    on<LoadMyApplicationsEvent>(_onLoadMyApplications);
    on<ApplyToJobEvent>(_onApplyToJob);
    on<WithdrawApplicationEvent>(_onWithdrawApplication);
    on<LoadJobApplicantsEvent>(_onLoadJobApplicants);
    on<UpdateApplicationStatusEvent>(_onUpdateApplicationStatus);
  }

  Future<void> _onApplyToJob(
    ApplyToJobEvent event,
    Emitter<ApplicationsState> emit,
  ) async {
    emit(const ApplicationsLoading());
    final result = await _applicationsRepository.applyToJob(event.jobId);
    result.fold(
      (failure) => emit(ApplicationsFailure(failure)),
      (application) => emit(
        ApplicationActionSuccess(
          message: 'Application sent successfully',
          updatedApplication: application,
        ),
      ),
    );
  }

  Future<void> _onLoadMyApplications(
    LoadMyApplicationsEvent event,
    Emitter<ApplicationsState> emit,
  ) async {
    emit(const ApplicationsLoading());
    final result = await _applicationsRepository.getMyApplications(
      status: event.status,
    );
    result.fold(
      (failure) => emit(ApplicationsFailure(failure)),
      (apps) => emit(
        MyApplicationsLoaded(
          applications: apps,
          selectedStatusFilter: event.status,
        ),
      ),
    );
  }

  Future<void> _onLoadJobApplicants(
    LoadJobApplicantsEvent event,
    Emitter<ApplicationsState> emit,
  ) async {
    emit(const ApplicationsLoading());
    final result = await _applicationsRepository.getJobApplicants(
      jobId: event.jobId,
      status: event.status,
    );
    result.fold(
      (failure) => emit(ApplicationsFailure(failure)),
      (applicants) => emit(
        JobApplicantsLoaded(
          jobId: event.jobId,
          applicants: applicants,
          selectedStatusFilter: event.status,
        ),
      ),
    );
  }

  Future<void> _onWithdrawApplication(
    WithdrawApplicationEvent event,
    Emitter<ApplicationsState> emit,
  ) async {
    final currentState = state;
    final result = await _applicationsRepository.withdrawApplication(
      event.applicationId,
    );

    result.fold((failure) => emit(ApplicationsFailure(failure)), (_) {
      emit(
        const ApplicationActionSuccess(
          message: 'Application withdrawn successfully',
        ),
      );
      if (currentState is MyApplicationsLoaded) {
        final updatedList = currentState.applications.map((app) {
          if (app.id == event.applicationId) {
            return app.copyWith(
              status: ApplicationStatus.withdrawn,
              decidedAt: DateTime.now(),
            );
          }
          return app;
        }).toList();
        emit(
          MyApplicationsLoaded(
            applications: updatedList,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      }
    });
  }

  Future<void> _onUpdateApplicationStatus(
    UpdateApplicationStatusEvent event,
    Emitter<ApplicationsState> emit,
  ) async {
    final currentState = state;
    final result = await _applicationsRepository.updateApplicationStatus(
      applicationId: event.applicationId,
      status: event.status,
    );

    result.fold((failure) => emit(ApplicationsFailure(failure)), (updatedApp) {
      emit(
        ApplicationActionSuccess(
          message: 'Status updated successfully',
          updatedApplication: updatedApp,
        ),
      );
      if (currentState is JobApplicantsLoaded) {
        final updatedApplicants = currentState.applicants.map((app) {
          return app.id == event.applicationId ? updatedApp : app;
        }).toList();
        emit(
          JobApplicantsLoaded(
            jobId: currentState.jobId,
            applicants: updatedApplicants,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      } else if (currentState is MyApplicationsLoaded) {
        final updatedApps = currentState.applications.map((app) {
          return app.id == event.applicationId ? updatedApp : app;
        }).toList();
        emit(
          MyApplicationsLoaded(
            applications: updatedApps,
            selectedStatusFilter: currentState.selectedStatusFilter,
          ),
        );
      }
    });
  }
}
