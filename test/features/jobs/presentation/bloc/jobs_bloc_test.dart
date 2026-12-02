import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_event.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_state.dart';

class _StubJobRepository implements JobRepository {
  Either<Failure, List<JobEntity>> result = const Right([]);

  @override
  Future<Either<Failure, List<JobEntity>>> getJobs({String? search}) async =>
      result;

  @override
  Future<Either<Failure, JobEntity>> getJobById(String id) {
    throw UnimplementedError();
  }

  @override
  void addJob(JobEntity job) {}
}

void main() {
  const job1 = JobEntity(
    id: '1',
    title: 'Flutter Dev',
    companyName: 'WorkBridge',
    companyLogo: 'logo1.png',
    location: 'Cairo',
    jobType: 'Full-time',
    salary: '30,000 EGP',
    matchPercentage: 90,
    tags: ['Flutter', 'BLoC'],
  );

  test('JobEntity includes companyLogo and tags in Equatable props', () {
    const differentLogo = JobEntity(
      id: '1',
      title: 'Flutter Dev',
      companyName: 'WorkBridge',
      companyLogo: 'logo2.png',
      location: 'Cairo',
      jobType: 'Full-time',
      salary: '30,000 EGP',
      matchPercentage: 90,
      tags: ['Flutter', 'BLoC'],
    );
    const differentTags = JobEntity(
      id: '1',
      title: 'Flutter Dev',
      companyName: 'WorkBridge',
      companyLogo: 'logo1.png',
      location: 'Cairo',
      jobType: 'Full-time',
      salary: '30,000 EGP',
      matchPercentage: 90,
      tags: ['Flutter'],
    );

    expect(job1, isNot(equals(differentLogo)));
    expect(job1, isNot(equals(differentTags)));
  });

  test(
    'JobsBloc emits [JobsLoading, JobsLoaded] on JobsFetched success',
    () async {
      final repo = _StubJobRepository()..result = const Right([job1]);
      final bloc = JobsBloc(repo);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          const JobsLoading(),
          const JobsLoaded([job1]),
        ]),
      );

      bloc.add(const JobsFetched());
      await expectation;
      await bloc.close();
    },
  );

  test('JobsBloc emits [JobsLoading, JobsFailure] on error', () async {
    final repo = _StubJobRepository()
      ..result = const Left(ServerFailure('Failed', statusCode: 500));
    final bloc = JobsBloc(repo);

    final expectation = expectLater(
      bloc.stream,
      emitsInOrder([
        const JobsLoading(),
        const JobsFailure(ServerFailure('Failed', statusCode: 500)),
      ]),
    );

    bloc.add(const JobsFetched());
    await expectation;
    await bloc.close();
  });
}
