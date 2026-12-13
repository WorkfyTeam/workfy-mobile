import 'package:dio/dio.dart';
import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/features/auth/data/models/business_profile_model.dart';
import 'package:workbridge/features/auth/data/models/seeker_profile_model.dart';
import 'package:workbridge/features/auth/data/models/skill_model.dart';
import 'package:workbridge/features/auth/data/models/user_document_model.dart';

abstract class ProfileRemoteDataSource {
  Future<SeekerProfileModel> getSeekerProfile();

  Future<SeekerProfileModel> updateSeekerProfile({
    String? location,
    List<JobType>? jobPreferences,
    List<String>? skillIds,
    String? bio,
  });

  Future<BusinessProfileModel> getBusinessProfile();

  Future<BusinessProfileModel> updateBusinessProfile({
    required String businessName,
    String? industry,
    String? location,
  });

  Future<UserDocumentModel> uploadDocument({
    required DocumentType documentType,
    required String filePath,
  });

  Future<List<UserDocumentModel>> getMyDocuments();

  Future<List<SkillModel>> getSkills({String? category});
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient _dioClient;

  ProfileRemoteDataSourceImpl(this._dioClient);

  @override
  Future<SeekerProfileModel> getSeekerProfile() async {
    final response = await _dioClient.get(ApiConstants.seekerProfile);
    return SeekerProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<SeekerProfileModel> updateSeekerProfile({
    String? location,
    List<JobType>? jobPreferences,
    List<String>? skillIds,
    String? bio,
  }) async {
    final body = <String, dynamic>{};
    if (location != null) body['location'] = location;
    if (bio != null) body['bio'] = bio;
    if (jobPreferences != null) {
      body['jobPreferences'] = jobPreferences.map((e) => e.toJson()).toList();
    }
    if (skillIds != null) body['skillIds'] = skillIds;

    final response = await _dioClient.patch(
      ApiConstants.seekerProfile,
      data: body,
    );
    return SeekerProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<BusinessProfileModel> getBusinessProfile() async {
    final response = await _dioClient.get(ApiConstants.businessProfile);
    return BusinessProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<BusinessProfileModel> updateBusinessProfile({
    required String businessName,
    String? industry,
    String? location,
  }) async {
    final body = <String, dynamic>{'businessName': businessName};
    if (industry != null) body['industry'] = industry;
    if (location != null) body['location'] = location;

    final response = await _dioClient.patch(
      ApiConstants.businessProfile,
      data: body,
    );
    return BusinessProfileModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<UserDocumentModel> uploadDocument({
    required DocumentType documentType,
    required String filePath,
  }) async {
    final formData = FormData.fromMap({
      'documentType': documentType.toJson(),
      'file': await MultipartFile.fromFile(filePath),
    });

    final response = await _dioClient.post(
      ApiConstants.documents,
      data: formData,
    );
    return UserDocumentModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<UserDocumentModel>> getMyDocuments() async {
    final response = await _dioClient.get(ApiConstants.myDocuments);
    final data = response.data as Map<String, dynamic>;
    final docsList = data['documents'] as List? ?? [];
    return docsList
        .map((e) => UserDocumentModel.fromJson(e as Map<String, dynamic>))
        .toList();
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
