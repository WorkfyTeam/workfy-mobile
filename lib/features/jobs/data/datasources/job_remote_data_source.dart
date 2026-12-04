import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/features/jobs/data/models/job_model.dart';

abstract class JobRemoteDataSource {
  Future<List<JobModel>> getMyJobs({
    JobStatus? status,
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
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
    };
    if (status != null) {
      queryParams['status'] = status.toJson();
    }

    final response = await _dioClient.get(
      ApiConstants.businessJobs,
      queryParameters: queryParams,
    );

    final data = response.data as Map<String, dynamic>;
    final jobsList = data['data'] as List? ?? [];
    return jobsList
        .map((e) => JobModel.fromJson(e as Map<String, dynamic>))
        .toList();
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
    final body = <String, dynamic>{
      'title': title,
      'description': description,
      'location': location,
      'jobType': jobType.toJson(),
      'payMin': payMin,
      'payMax': payMax,
      'payPeriod': payPeriod.toJson(),
      'positionsCount': positionsCount,
      'startDate': _formatDate(startDate),
      'skillIds': skillIds,
    };
    if (endDate != null) {
      body['endDate'] = _formatDate(endDate);
    }

    final response = await _dioClient.post(
      ApiConstants.businessJobs,
      data: body,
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
    if (startDate != null) body['startDate'] = _formatDate(startDate);
    if (endDate != null) body['endDate'] = _formatDate(endDate);
    if (skillIds != null) body['skillIds'] = skillIds;
    if (status != null) body['status'] = status.toJson();

    final response = await _dioClient.patch(
      '${ApiConstants.businessJobs}/$id',
      data: body,
    );
    return JobModel.fromJson(response.data as Map<String, dynamic>);
  }

  static String _formatDate(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
