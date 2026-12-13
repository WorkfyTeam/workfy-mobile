import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';

class JobsBloc extends Bloc<JobsEvent, JobsState> {
  final JobRepository _jobRepository;

  JobsBloc(this._jobRepository) : super(const JobsInitial()) {
    on<MyJobsFetched>(_onMyJobsFetched);
    on<JobsFetched>(_onJobsFetched);
    on<JobsRefreshed>(_onJobsRefreshed);
    on<JobCreateRequested>(_onJobCreateRequested);
    on<JobSkillsFetched>(_onJobSkillsFetched);
    on<JobDeleteRequested>(_onJobDeleteRequested);
  }

  Future<void> _onMyJobsFetched(
    MyJobsFetched event,
    Emitter<JobsState> emit,
  ) async {
    await _onJobsFetched(
      JobsFetched(page: event.page, isMyJobsOnly: true),
      emit,
    );
  }

  Future<void> _onJobsFetched(
    JobsFetched event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobsLoading());
    final result = event.isMyJobsOnly
        ? await _jobRepository.getMyJobs(page: event.page, limit: 20)
        : await _jobRepository.getJobs(
            search: event.search,
            page: event.page,
            limit: 20,
          );

    result.fold((failure) => emit(JobsFailure(failure)), (allReturnedJobs) {
      var filteredJobs = allReturnedJobs;
      if (event.search != null && event.search!.trim().isNotEmpty) {
        final query = event.search!.trim().toLowerCase();
        filteredJobs = allReturnedJobs.where((j) {
          return j.title.toLowerCase().contains(query) ||
              j.description.toLowerCase().contains(query) ||
              j.location.toLowerCase().contains(query) ||
              j.businessName.toLowerCase().contains(query);
        }).toList();
      }

      final totalJobsCount = filteredJobs.length;
      final targetPage = event.page < 1 ? 1 : event.page;
      final startIndex = (targetPage - 1) * 10;

      final pageJobs = (startIndex < totalJobsCount)
          ? filteredJobs.skip(startIndex).take(10).toList()
          : (totalJobsCount <= 10 ? filteredJobs : <JobEntity>[]);

      emit(
        JobsLoaded(
          pageJobs,
          searchQuery: event.search,
          currentPage: targetPage,
          totalJobs: totalJobsCount,
          isMyJobsOnly: event.isMyJobsOnly,
        ),
      );
    });
  }

  Future<void> _onJobsRefreshed(
    JobsRefreshed event,
    Emitter<JobsState> emit,
  ) async {
    await _onJobsFetched(
      JobsFetched(
        search: event.search,
        page: 1,
        isMyJobsOnly: event.isMyJobsOnly,
      ),
      emit,
    );
  }

  Future<void> _onJobCreateRequested(
    JobCreateRequested event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobsLoading());
    final result = await _jobRepository.createJob(
      title: event.title,
      description: event.description,
      location: event.location,
      jobType: event.jobType,
      payMin: event.payMin,
      payMax: event.payMax,
      payPeriod: event.payPeriod,
      positionsCount: event.positionsCount,
      startDate: event.startDate,
      endDate: event.endDate,
      skillIds: event.skillIds,
    );
    result.fold(
      (failure) => emit(JobsFailure(failure)),
      (job) => emit(JobCreatedSuccess(job)),
    );
  }

  Future<void> _onJobSkillsFetched(
    JobSkillsFetched event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobSkillsLoading());
    final result = await _jobRepository.getSkills(category: event.category);
    result.fold(
      (failure) => emit(JobSkillsFailure(failure)),
      (skills) => emit(JobSkillsLoaded(skills)),
    );
  }

  Future<void> _onJobDeleteRequested(
    JobDeleteRequested event,
    Emitter<JobsState> emit,
  ) async {
    final currentState = state;
    final result = await _jobRepository.deleteJob(event.id);
    result.fold((failure) => emit(JobsFailure(failure)), (_) {
      if (currentState is JobsLoaded) {
        final updatedJobs = currentState.jobs
            .where((job) => job.id != event.id)
            .toList();
        emit(JobDeletedSuccess(updatedJobs));
      } else {
        emit(const JobDeletedSuccess([]));
      }
    });
  }
}
