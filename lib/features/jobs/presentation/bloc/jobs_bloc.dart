import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';

class JobsBloc extends Bloc<JobsEvent, JobsState> {
  final JobRepository _jobRepository;

  JobsBloc(this._jobRepository) : super(const JobsInitial()) {
    on<JobsFetched>(_onJobsFetched);
    on<JobsRefreshed>(_onJobsRefreshed);
  }

  Future<void> _onJobsFetched(
    JobsFetched event,
    Emitter<JobsState> emit,
  ) async {
    emit(const JobsLoading());
    await _loadJobs(search: event.search, emit: emit);
  }

  Future<void> _onJobsRefreshed(
    JobsRefreshed event,
    Emitter<JobsState> emit,
  ) async {
    await _loadJobs(search: event.search, emit: emit);
  }

  Future<void> _loadJobs({
    String? search,
    required Emitter<JobsState> emit,
  }) async {
    final result = await _jobRepository.getJobs(search: search);
    result.fold(
      (failure) => emit(JobsFailure(failure)),
      (jobs) => emit(JobsLoaded(jobs, searchQuery: search)),
    );
  }
}
