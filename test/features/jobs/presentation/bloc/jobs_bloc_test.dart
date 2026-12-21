import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/auth/domain/entities/skill_entity.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';

class _StubJobRepository implements JobRepository {
  Either<Failure, List<JobEntity>> myJobsResult = const Right([]);
  Either<Failure, JobEntity>? createJobResult;
  Either<Failure, List<SkillEntity>> skillsResult = const Right([]);
  int getMyJobsCalls = 0;

  @override
  Future<Either<Failure, List<JobEntity>>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    getMyJobsCalls++;
    return myJobsResult;
  }

  @override
  Future<Either<Failure, JobEntity>> createJob({
    required String title,
    required String description,
    required String location,
    required JobType jobType,
    required double payMin,
    required double payMax,
    required PayPeriod payPeriod,
    required int positionsCount,
    required DateTime startDate,
    DateTime? endDate,
    required List<String> skillIds,
  }) async => createJobResult!;

  @override
  Future<Either<Failure, JobEntity>> updateJob({
    required String id,
    String? title,
    String? description,
    String? location,
    JobType? jobType,
    double? payMin,
    double? payMax,
    PayPeriod? payPeriod,
    int? positionsCount,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? skillIds,
    JobStatus? status,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<SkillEntity>>> getSkills({
    String? category,
  }) async => skillsResult;

  @override
  Future<Either<Failure, SkillEntity>> createSkill({
    required String name,
    String? category,
  }) async =>
      Right(SkillEntity(id: 'skill-id', name: name, category: category));

  @override
  Future<Either<Failure, List<JobEntity>>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  }) async => myJobsResult;

  @override
  Future<Either<Failure, JobEntity>> getJobById(String id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, void>> deleteJob(String id) async {
    return const Right(null);
  }
}

void main() {
  final job1 = JobEntity(
    id: '1',
    title: 'Flutter Developer',
    description: 'Build cross-platform mobile apps',
    location: 'Cairo',
    jobType: JobType.partTime,
    payMin: 20000,
    payMax: 30000,
    payPeriod: PayPeriod.month,
    positionsCount: 1,
    startDate: DateTime.parse('2026-02-01T00:00:00.000Z'),
    status: JobStatus.open,
    businessName: 'WorkBridge Studio',
    skills: const [
      SkillEntity(id: 's1', name: 'Flutter', category: 'Tech'),
    ],
    applicationsCount: 2,
    createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
  );

  test('JobEntity equatable props check', () {
    final job2 = JobEntity(
      id: '1',
      title: 'Flutter Developer',
      description: 'Build cross-platform mobile apps',
      location: 'Cairo',
      jobType: JobType.partTime,
      payMin: 20000,
      payMax: 30000,
      payPeriod: PayPeriod.month,
      positionsCount: 1,
      startDate: DateTime.parse('2026-02-01T00:00:00.000Z'),
      status: JobStatus.open,
      businessName: 'WorkBridge Studio',
      skills: const [
        SkillEntity(id: 's1', name: 'Flutter', category: 'Tech'),
      ],
      applicationsCount: 2,
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
    );

    expect(job1, equals(job2));
  });

  test(
    'JobsBloc emits [JobsLoading, JobsLoaded] on MyJobsFetched success',
    () async {
      final repo = _StubJobRepository()..myJobsResult = Right([job1]);
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobsLoading(),
          JobsLoaded([job1], currentPage: 1, totalJobs: 1, isMyJobsOnly: true),
        ]),
      );

      bloc.add(const MyJobsFetched());
      await expectation;
      await bloc.close();
    },
  );

  test('JobsBloc emits [JobsLoading, JobsFailure] on error', () async {
    final repo = _StubJobRepository()
      ..myJobsResult = const Left(ServerFailure('Failed', statusCode: 500));
    final bloc = JobsBloc(repo);

    final expectation = expectLater(
      bloc.stream,
      emitsInOrder([
        const JobsLoading(),
        const JobsFailure(ServerFailure('Failed', statusCode: 500)),
      ]),
    );

    bloc.add(const MyJobsFetched());
    await expectation;
    await bloc.close();
  });

  test(
    'JobsBloc emits [JobSkillsLoading, JobSkillsLoaded] on JobSkillsFetched success',
    () async {
      const skills = [
        SkillEntity(id: 's1', name: 'Barista', category: 'Hospitality'),
      ];
      final repo = _StubJobRepository()..skillsResult = const Right(skills);
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobSkillsLoading(),
          const JobSkillsLoaded(skills),
        ]),
      );

      bloc.add(const JobSkillsFetched());
      await expectation;
      await bloc.close();
    },
  );

  test(
    'JobsBloc emits [JobSkillsLoading, JobSkillsFailure] on JobSkillsFetched failure',
    () async {
      final repo = _StubJobRepository()
        ..skillsResult = const Left(NetworkFailure('No internet'));
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobSkillsLoading(),
          const JobSkillsFailure(NetworkFailure('No internet')),
        ]),
      );

      bloc.add(const JobSkillsFetched());
      await expectation;
      await bloc.close();
    },
  );

  test(
    'JobsBloc emits [JobsLoading, JobCreatedSuccess] on JobCreateRequested success',
    () async {
      final repo = _StubJobRepository()..createJobResult = Right(job1);
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobsLoading(),
          JobCreatedSuccess(job1),
        ]),
      );

      bloc.add(
        JobCreateRequested(
          title: 'Flutter Developer',
          description: 'Build cross-platform mobile apps',
          location: 'Cairo',
          jobType: JobType.partTime,
          payMin: 20000,
          payMax: 30000,
          payPeriod: PayPeriod.month,
          positionsCount: 1,
          startDate: DateTime(2026, 2, 1),
          skillIds: const ['s1'],
        ),
      );
      await expectation;
      await bloc.close();
    },
  );

  test(
    'JobsBloc emits [JobsLoading, JobsFailure] on JobCreateRequested 403',
    () async {
      final repo = _StubJobRepository()
        ..createJobResult = const Left(
          ServerFailure('User is not verified', statusCode: 403),
        );
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobsLoading(),
          const JobsFailure(
            ServerFailure('User is not verified', statusCode: 403),
          ),
        ]),
      );

      bloc.add(
        JobCreateRequested(
          title: 'Flutter Developer',
          description: 'Build apps',
          location: 'Cairo',
          jobType: JobType.partTime,
          payMin: 20000,
          payMax: 30000,
          payPeriod: PayPeriod.month,
          positionsCount: 1,
          startDate: DateTime(2026, 2, 1),
          skillIds: const ['s1'],
        ),
      );
      await expectation;
      await bloc.close();
    },
  );
}
