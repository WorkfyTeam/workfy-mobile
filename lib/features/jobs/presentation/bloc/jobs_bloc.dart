import 'package:flutter_bloc/flutter_bloc.dart';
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
  }

  Future<void> _onMyJobsFetched(
    MyJobsFetched event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobsLoading());
    final result = await _jobRepository.getMyJobs(
      status: event.status,
      page: event.page,
    );
    result.fold(
      (failure) => emit(JobsFailure(failure)),
      (jobs) => emit(JobsLoaded(jobs)),
    );
  }

  Future<void> _onJobsFetched(
    JobsFetched event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobsLoading());
    final result = await _jobRepository.getMyJobs();
    result.fold(
      (failure) => emit(JobsFailure(failure)),
      (jobs) => emit(JobsLoaded(jobs, searchQuery: event.search)),
    );
  }

  Future<void> _onJobsRefreshed(
    JobsRefreshed event,
    Emitter<JobsState> emit,
  ) async {
    final result = await _jobRepository.getMyJobs();
    result.fold(
      (failure) => emit(JobsFailure(failure)),
      (jobs) => emit(JobsLoaded(jobs, searchQuery: event.search)),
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
}
