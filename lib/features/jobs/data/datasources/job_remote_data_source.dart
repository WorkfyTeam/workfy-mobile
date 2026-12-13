import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';
import 'package:workbridge/features/jobs/data/models/create_job_request.dart';
import 'package:workbridge/features/jobs/data/models/job_model.dart';

abstract class JobRemoteDataSource {
  Future<List<JobModel>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<List<JobModel>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  });

  Future<JobModel> createJob({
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
  });

  Future<JobModel> updateJob({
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
  });

  Future<void> deleteJob(String id);

  Future<List<SkillModel>> getSkills({String? category});
}

class JobRemoteDataSourceImpl implements JobRemoteDataSource {
  final DioClient _dioClient;

  JobRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<JobModel>> getMyJobs({
    JobStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{'page': page, 'limit': limit};
    if (status != null) {
      queryParams['status'] = status.toJson();
    }

    final response = await _dioClient.get(
      ApiConstants.businessGetJobs,
      queryParameters: queryParams,
    );

    final data = response.data as Map<String, dynamic>;
    final jobsList = data['data'] as List? ?? [];
    return jobsList
        .map((e) => JobModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<JobModel>> getJobs({
    String? search,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{'page': page, 'limit': limit};
    if (search != null && search.isNotEmpty) {
      queryParams['search'] = search;
    }

    try {
      final response = await _dioClient.get(
        '/jobs',
        queryParameters: queryParams,
      );
      final dynamic data = response.data;
      final List jobsList;
      if (data is Map<String, dynamic> && data.containsKey('data')) {
        jobsList = data['data'] as List? ?? [];
      } else if (data is List) {
        jobsList = data;
      } else {
        jobsList = [];
      }
      return jobsList
          .whereType<Map<String, dynamic>>()
          .map((e) => JobModel.fromJson(e))
          .toList();
    } catch (_) {
      return getMyJobs(page: page, limit: limit);
    }
  }

  @override
  Future<JobModel> createJob({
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
  }) async {
    final request = CreateJobRequest(
      title: title,
      description: description,
      location: location,
      jobType: jobType,
      payMin: payMin,
      payMax: payMax,
      payPeriod: payPeriod,
      positionsCount: positionsCount,
      startDate: startDate,
      endDate: endDate,
      skillIds: skillIds,
    );

    final response = await _dioClient.post(
      ApiConstants.businessCreateJob,
      data: request.toJson(),
    );
    return JobModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<JobModel> updateJob({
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
  }) async {
    final body = <String, dynamic>{};
    if (title != null) body['title'] = title;
    if (description != null) body['description'] = description;
    if (location != null) body['location'] = location;
    if (jobType != null) body['jobType'] = jobType.toJson();
    if (payMin != null) body['payMin'] = payMin;
    if (payMax != null) body['payMax'] = payMax;
    if (payPeriod != null) body['payPeriod'] = payPeriod.toJson();
    if (positionsCount != null) body['positionsCount'] = positionsCount;
    if (startDate != null) {
      body['startDate'] = CreateJobRequest.formatDate(startDate);
    }
    if (endDate != null) {
      body['endDate'] = CreateJobRequest.formatDate(endDate);
    }
    if (skillIds != null) body['skillIds'] = skillIds;
    if (status != null) body['status'] = status.toJson();

    final response = await _dioClient.patch(
      '${ApiConstants.businessGetJobs}/$id',
      data: body,
    );
    return JobModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> deleteJob(String id) async {
    await _dioClient.delete(ApiConstants.businessJobById(id));
  }

  @override
  Future<List<SkillModel>> getSkills({String? category}) async {
    final queryParams = <String, dynamic>{};
    if (category != null && category.isNotEmpty) {
      queryParams['category'] = category;
    }

    final response = await _dioClient.get(
      ApiConstants.skills,
      queryParameters: queryParams,
    );
    final list = response.data as List? ?? [];
    return list
        .map((e) => SkillModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
