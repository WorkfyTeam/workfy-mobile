import 'package:equatable/equatable.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';

abstract class JobsState extends Equatable {
  const JobsState();

  @override
  List<Object?> get props => [];
}

class JobsInitial extends JobsState {
  const JobsInitial();
}

class JobsLoading extends JobsState {
  const JobsLoading();
}

class JobsLoaded extends JobsState {
  final List<JobEntity> jobs;
  final String? searchQuery;
  final int currentPage;
  final int totalJobs;
  final bool isMyJobsOnly;

  const JobsLoaded(
    this.jobs, {
    this.searchQuery,
    this.currentPage = 1,
    this.totalJobs = 0,
    this.isMyJobsOnly = false,
  });

  int get totalPages =>
      (totalJobs / 10).ceil() < 1 ? 1 : (totalJobs / 10).ceil();

  @override
  List<Object?> get props => [
    jobs,
    searchQuery,
    currentPage,
    totalJobs,
    isMyJobsOnly,
  ];
}

class JobSkillsLoading extends JobsState {
  const JobSkillsLoading();
}

class JobSkillsLoaded extends JobsState {
  final List<SkillEntity> skills;

  const JobSkillsLoaded(this.skills);

  @override
  List<Object?> get props => [skills];
}

class JobSkillsFailure extends JobsState {
  final Failure failure;

  const JobSkillsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class JobCreatedSuccess extends JobsState {
  final JobEntity job;

  const JobCreatedSuccess(this.job);

  @override
  List<Object?> get props => [job];
}

class JobsFailure extends JobsState {
  final Failure failure;

  const JobsFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}

class JobDeletedSuccess extends JobsState {
  final List<JobEntity> jobs;

  const JobDeletedSuccess(this.jobs);

  @override
  List<Object?> get props => [jobs];
}
