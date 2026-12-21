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

  Future<SkillModel> createSkill({required String name, String? category});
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

    return _unwrapList(response.data, JobModel.fromJson);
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
      return _unwrapList(response.data, JobModel.fromJson);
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
    return JobModel.fromJson(_unwrapMap(response.data));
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
    return JobModel.fromJson(_unwrapMap(response.data));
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
    return _unwrapList(response.data, SkillModel.fromJson);
  }

  @override
  Future<SkillModel> createSkill({
    required String name,
    String? category,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.skills,
      data: {
        'name': name,
        if (category != null && category.isNotEmpty) 'category': category,
      },
    );
    final map = _unwrapMap(response.data);
    return SkillModel.fromJson(map);
  }

  Map<String, dynamic> _unwrapMap(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      if (responseData['data'] is Map<String, dynamic>) {
        return responseData['data'] as Map<String, dynamic>;
      }
      if (responseData['job'] is Map<String, dynamic>) {
        return responseData['job'] as Map<String, dynamic>;
      }
      return responseData;
    }
    return <String, dynamic>{};
  }

  List<T> _unwrapList<T>(
    dynamic responseData,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final List rawList;
    if (responseData is Map<String, dynamic>) {
      if (responseData['data'] is List) {
        rawList = responseData['data'] as List;
      } else if (responseData['jobs'] is List) {
        rawList = responseData['jobs'] as List;
      } else {
        rawList = const [];
      }
    } else if (responseData is List) {
      rawList = responseData;
    } else {
      rawList = const [];
    }
    return rawList.whereType<Map<String, dynamic>>().map(fromJson).toList();
  }
}
