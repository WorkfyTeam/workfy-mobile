import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/features/repairs/data/models/repair_application_model.dart';
import 'package:workbridge/features/repairs/data/models/repair_request_model.dart';
import 'package:workbridge/features/repairs/data/models/repair_review_model.dart';

abstract class RepairsRemoteDataSource {
  Future<RepairRequestModel> createRepair({
    required String title,
    required String description,
    required String location,
    String? skillId,
    required double budgetMin,
    required double budgetMax,
    String? contactPhone,
  });

  Future<List<RepairRequestModel>> getOpenRepairs({
    String? search,
    String? location,
    String? skillId,
    double? minBudget,
    int page = 1,
    int limit = 20,
  });

  Future<List<RepairRequestModel>> getMyRepairs({
    RepairStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<RepairRequestModel> getRepairById(String id);

  Future<RepairRequestModel> updateOrCancelRepair(
    String id,
    Map<String, dynamic> payload,
  );

  Future<List<RepairApplicationModel>> getRepairApplicants({
    required String repairId,
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<RepairRequestModel> completeRepair(String repairId);

  Future<RepairApplicationModel> applyToRepair(String repairId);

  Future<List<RepairApplicationModel>> getMyRepairApplications({
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  });

  Future<RepairApplicationModel> acceptRepairApplication(String applicationId);

  Future<RepairApplicationModel> rejectRepairApplication(String applicationId);

  Future<RepairApplicationModel> withdrawRepairApplication(
    String applicationId,
  );

  Future<RepairReviewModel> submitRepairReview({
    required String repairId,
    required int score,
    String? comment,
  });

  Future<UserReviewsSummaryModel> getUserReviews({
    required String userId,
    int page = 1,
    int limit = 20,
  });
}

class RepairsRemoteDataSourceImpl implements RepairsRemoteDataSource {
  final DioClient _dioClient;

  RepairsRemoteDataSourceImpl(this._dioClient);

  @override
  Future<RepairRequestModel> createRepair({
    required String title,
    required String description,
    required String location,
    String? skillId,
    required double budgetMin,
    required double budgetMax,
    String? contactPhone,
  }) async {
    final model = RepairRequestModel(
      id: '',
      title: title,
      description: description,
      location: location,
      skillId: skillId,
      budgetMin: budgetMin,
      budgetMax: budgetMax,
      contactPhone: contactPhone,
      status: RepairStatus.open,
      createdAt: DateTime.now(),
    );

    final response = await _dioClient.post(
      ApiConstants.repairs,
      data: model.toCreateJson(),
    );
    return RepairRequestModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<List<RepairRequestModel>> getOpenRepairs({
    String? search,
    String? location,
    String? skillId,
    double? minBudget,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      if (location != null && location.trim().isNotEmpty)
        'location': location.trim(),
      if (skillId != null && skillId.trim().isNotEmpty)
        'skillId': skillId.trim(),
      if (minBudget != null) 'minBudget': minBudget,
    };

    final response = await _dioClient.get(
      ApiConstants.repairs,
      queryParameters: queryParams,
    );
    return _unwrapList(response.data, RepairRequestModel.fromJson);
  }

  @override
  Future<List<RepairRequestModel>> getMyRepairs({
    RepairStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (status != null) 'status': status.toJson(),
    };

    final response = await _dioClient.get(
      ApiConstants.myRepairs,
      queryParameters: queryParams,
    );
    return _unwrapList(response.data, RepairRequestModel.fromJson);
  }

  @override
  Future<RepairRequestModel> getRepairById(String id) async {
    final response = await _dioClient.get(ApiConstants.repairById(id));
    return RepairRequestModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<RepairRequestModel> updateOrCancelRepair(
    String id,
    Map<String, dynamic> payload,
  ) async {
    final response = await _dioClient.patch(
      ApiConstants.repairById(id),
      data: payload,
    );
    return RepairRequestModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<List<RepairApplicationModel>> getRepairApplicants({
    required String repairId,
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (status != null) 'status': status.toJson(),
    };

    final response = await _dioClient.get(
      ApiConstants.repairApplicants(repairId),
      queryParameters: queryParams,
    );
    return _unwrapList(response.data, RepairApplicationModel.fromJson);
  }

  @override
  Future<RepairRequestModel> completeRepair(String repairId) async {
    final response = await _dioClient.patch(
      ApiConstants.completeRepair(repairId),
    );
    return RepairRequestModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<RepairApplicationModel> applyToRepair(String repairId) async {
    final response = await _dioClient.post(
      ApiConstants.applyToRepair(repairId),
    );
    return RepairApplicationModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<List<RepairApplicationModel>> getMyRepairApplications({
    RepairApplicationStatus? status,
    int page = 1,
    int limit = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (status != null) 'status': status.toJson(),
    };

    final response = await _dioClient.get(
      ApiConstants.myRepairApplications,
      queryParameters: queryParams,
    );
    return _unwrapList(response.data, RepairApplicationModel.fromJson);
  }

  @override
  Future<RepairApplicationModel> acceptRepairApplication(
    String applicationId,
  ) async {
    final response = await _dioClient.patch(
      ApiConstants.acceptRepairApplication(applicationId),
    );
    return RepairApplicationModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<RepairApplicationModel> rejectRepairApplication(
    String applicationId,
  ) async {
    final response = await _dioClient.patch(
      ApiConstants.rejectRepairApplication(applicationId),
    );
    return RepairApplicationModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<RepairApplicationModel> withdrawRepairApplication(
    String applicationId,
  ) async {
    final response = await _dioClient.patch(
      ApiConstants.withdrawRepairApplication(applicationId),
    );
    return RepairApplicationModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<RepairReviewModel> submitRepairReview({
    required String repairId,
    required int score,
    String? comment,
  }) async {
    final payload = <String, dynamic>{
      'score': score,
      if (comment != null && comment.trim().isNotEmpty)
        'comment': comment.trim(),
    };

    final response = await _dioClient.post(
      ApiConstants.reviewRepair(repairId),
      data: payload,
    );
    return RepairReviewModel.fromJson(_unwrapMap(response.data));
  }

  @override
  Future<UserReviewsSummaryModel> getUserReviews({
    required String userId,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _dioClient.get(
      ApiConstants.userReviews(userId),
      queryParameters: {'page': page, 'limit': limit},
    );
    return UserReviewsSummaryModel.fromJson(_unwrapMap(response.data));
  }

  Map<String, dynamic> _unwrapMap(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      if (responseData['data'] is Map<String, dynamic>) {
        return responseData['data'] as Map<String, dynamic>;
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
    if (responseData is Map<String, dynamic> && responseData['data'] is List) {
      rawList = responseData['data'] as List;
    } else if (responseData is List) {
      rawList = responseData;
    } else {
      rawList = const [];
    }
    return rawList.whereType<Map<String, dynamic>>().map(fromJson).toList();
  }
}
