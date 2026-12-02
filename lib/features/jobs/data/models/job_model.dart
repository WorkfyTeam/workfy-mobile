import 'package:workbridge/features/jobs/domain/entities/job_entity.dart';

class JobModel extends JobEntity {
  const JobModel({
    required super.id,
    required super.title,
    required super.companyName,
    required super.companyLogo,
    required super.location,
    required super.jobType,
    required super.salary,
    required super.matchPercentage,
    required super.tags,
    super.description,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    final salaryText =
        json['salary'] as String? ??
        _formatSalaryRange(json['salaryMin'], json['salaryMax']);

    return JobModel(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      companyName: (json['companyName'] ?? json['company'] ?? '').toString(),
      companyLogo: (json['companyLogo'] ?? '').toString(),
      location: (json['location'] ?? '').toString(),
      jobType: (json['jobType'] ?? '').toString(),
      salary: salaryText,
      matchPercentage: (json['matchPercentage'] as num?)?.toInt() ?? 0,
      tags: List<String>.from(json['tags'] ?? const []),
      description: (json['description'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'companyName': companyName,
      'companyLogo': companyLogo,
      'location': location,
      'jobType': jobType,
      'salary': salary,
      'matchPercentage': matchPercentage,
      'tags': tags,
      'description': description,
    };
  }

  static String _formatSalaryRange(dynamic min, dynamic max) {
    if (min != null && max != null) {
      return '$min - $max EGP';
    }
    if (min != null) return '$min EGP';
    if (max != null) return '$max EGP';
    return '';
  }
}
