import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/features/applications/data/models/application_model.dart';

abstract class ApplicationsRemoteDataSource {
  Future<ApplicationModel> applyToJob(String jobId);

  Future<List<ApplicationModel>> getMyApplications({
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<void> withdrawApplication(String applicationId);

  Future<List<ApplicationModel>> getJobApplicants({
    required String jobId,
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<ApplicationModel> updateApplicationStatus({
    required String applicationId,
    required ApplicationStatus status,
  });
}

class ApplicationsRemoteDataSourceImpl implements ApplicationsRemoteDataSource {
  final DioClient _dioClient;

  ApplicationsRemoteDataSourceImpl(this._dioClient);

  @override
  Future<ApplicationModel> applyToJob(String jobId) async {
    final response = await _dioClient.post(
      ApiConstants.applications,
      data: {'jobId': jobId},
    );
    final rawData = response.data;
    final jsonMap = rawData is Map<String, dynamic>
        ? (rawData['data'] is Map<String, dynamic>
              ? rawData['data'] as Map<String, dynamic>
              : rawData)
        : <String, dynamic>{};
    return ApplicationModel.fromJson(jsonMap);
  }

  @override
  Future<List<ApplicationModel>> getMyApplications({
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{'page': page, 'limit': limit};
    if (status != null) {
      queryParams['status'] = status.toJson();
    }

    final response = await _dioClient.get(
      ApiConstants.myApplications,
      queryParameters: queryParams,
    );

    return _parseApplicationList(response.data);
  }

  @override
  Future<void> withdrawApplication(String applicationId) async {
    await _dioClient.delete(ApiConstants.applicationById(applicationId));
  }

  @override
  Future<List<ApplicationModel>> getJobApplicants({
    required String jobId,
    ApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{'page': page, 'limit': limit};
    if (status != null) {
      queryParams['status'] = status.toJson();
    }

    final response = await _dioClient.get(
      ApiConstants.jobApplicants(jobId),
      queryParameters: queryParams,
    );

    return _parseApplicationList(response.data);
  }

  @override
  Future<ApplicationModel> updateApplicationStatus({
    required String applicationId,
    required ApplicationStatus status,
  }) async {
    final response = await _dioClient.patch(
      ApiConstants.updateApplicationStatus(applicationId),
      data: {'status': status.toJson()},
    );

    final rawData = response.data;
    final jsonMap = rawData is Map<String, dynamic>
        ? (rawData['data'] is Map<String, dynamic>
              ? rawData['data'] as Map<String, dynamic>
              : rawData)
        : <String, dynamic>{};

    return ApplicationModel.fromJson(jsonMap);
  }

  List<ApplicationModel> _parseApplicationList(dynamic responseData) {
    final List rawList;
    if (responseData is Map<String, dynamic> &&
        responseData.containsKey('data')) {
      rawList = responseData['data'] as List? ?? [];
    } else if (responseData is List) {
      rawList = responseData;
    } else {
      rawList = [];
    }
    return rawList
        .whereType<Map<String, dynamic>>()
        .map((json) => ApplicationModel.fromJson(json))
        .toList();
  }
}
