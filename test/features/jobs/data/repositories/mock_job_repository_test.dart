import 'package:flutter_test/flutter_test.dart';
import 'package:workbridge/features/jobs/data/repositories/mock_job_repository.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';

void main() {
  test(
    'newly posted job appears first in the feed and search results',
    () async {
      final repository = MockJobRepository();
      const newJob = JobEntity(
        id: 'local_test_job',
        title: 'Demo QA Engineer',
        companyName: 'WorkBridge Studio',
        companyLogo: '',
        location: 'Remote',
        jobType: 'Full-time',
        salary: '20,000 EGP / Month',
        matchPercentage: 0,
        tags: ['Flutter', 'Testing'],
        description: 'Help us test our mobile app.',
      );

      repository.addJob(newJob);

      final allJobs = await repository.getJobs();
      final matchingJobs = await repository.getJobs(
        search: 'WorkBridge Studio',
      );

      final firstJob = allJobs
          .getOrElse(() => throw StateError('Expected jobs'))
          .first;
      final searchResult = matchingJobs
          .getOrElse(() => throw StateError('Expected jobs'))
          .single;

      expect(firstJob.title, newJob.title);
      expect(firstJob.description, newJob.description);
      expect(searchResult.title, newJob.title);
    },
  );
}
