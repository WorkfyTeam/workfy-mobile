import 'package:dartz/dartz.dart';
import 'package:workbridge/core/errors/failures.dart';
import 'package:workbridge/features/jobs/data/models/job_model.dart';
import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';

class MockJobRepository implements JobRepository {
  final List<JobModel> _mockJobs = [
    JobModel(
      id: 'job_1',
      title: 'Senior UI/UX Designer',
      companyName: 'Vodafone Egypt',
      companyLogo: 'https://via.placeholder.com/150',
      location: 'New Cairo, Cairo',
      jobType: 'Full-time',
      salary: '25,000 EGP / Month',
      matchPercentage: 92,
      tags: ['Figma', 'UI/UX', 'User Research'],
    ),
    JobModel(
      id: 'job_2',
      title: 'Flutter Mobile Developer',
      companyName: 'Paymob',
      companyLogo: 'https://via.placeholder.com/150',
      location: 'Maadi, Cairo',
      jobType: 'Full-time',
      salary: '30,000 EGP / Month',
      matchPercentage: 88,
      tags: ['Flutter', 'Dart', 'BLoC', 'Clean Architecture'],
    ),
    JobModel(
      id: 'job_3',
      title: 'Digital Marketing Specialist',
      companyName: 'Swvl',
      companyLogo: 'https://via.placeholder.com/150',
      location: 'Alexandria',
      jobType: 'Remote',
      salary: '18,000 EGP / Month',
      matchPercentage: 79,
      tags: ['SEO', 'Google Ads', 'Social Media'],
    ),
    JobModel(
      id: 'job_4',
      title: 'Digital Marketing Specialist 2',
      companyName: 'Swvl',
      companyLogo: 'https://via.placeholder.com/150',
      location: 'Alexandria',
      jobType: 'Remote',
      salary: '18,000 EGP / Month',
      matchPercentage: 79,
      tags: ['SEO', 'Google Ads', 'Social Media'],
    ),
    JobModel(
      id: 'job_5',
      title: 'Digital Marketing Specialist 3',
      companyName: 'Swvl',
      companyLogo: 'https://via.placeholder.com/150',
      location: 'Alexandria',
      jobType: 'Remote',
      salary: '18,000 EGP / Month',
      matchPercentage: 79,
      tags: ['SEO', 'Google Ads', 'Social Media'],
    ),
  ];

  @override
  Future<Either<Failure, List<JobEntity>>> getJobs({String? search}) async {
    await Future.delayed(const Duration(seconds: 1));
    final query = search?.trim().toLowerCase();
    if (query == null || query.isEmpty) {
      return Right(_mockJobs);
    }

    final filtered = _mockJobs.where((job) {
      return job.title.toLowerCase().contains(query) ||
          job.companyName.toLowerCase().contains(query) ||
          job.location.toLowerCase().contains(query) ||
          job.tags.any((tag) => tag.toLowerCase().contains(query));
    }).toList();

    return Right(filtered);
  }

  @override
  Future<Either<Failure, JobEntity>> getJobById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    try {
      final job = _mockJobs.firstWhere((element) => element.id == id);
      return Right(job);
    } on StateError {
      return const Left(ServerFailure('Job not found', statusCode: 404));
    }
  }

  @override
  void addJob(JobEntity job) {
    _mockJobs.insert(
      0,
      JobModel(
        id: job.id,
        title: job.title,
        companyName: job.companyName,
        companyLogo: job.companyLogo,
        location: job.location,
        jobType: job.jobType,
        salary: job.salary,
        matchPercentage: job.matchPercentage,
        tags: List.unmodifiable(job.tags),
        description: job.description,
      ),
    );
  }
}
