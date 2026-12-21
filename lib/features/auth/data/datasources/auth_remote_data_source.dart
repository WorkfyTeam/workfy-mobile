import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/enums/enums.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required Role role,
  });

  Future<bool> isEmailExist({required String email});

  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  Future<UserModel> getCurrentUser();

  Future<void> deleteAccount();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient _dioClient;
  final SecureStorageService _secureStorageService;

  AuthRemoteDataSourceImpl(this._dioClient, this._secureStorageService);

  @override
  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required Role role,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.register,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'role': role.toJson(),
      },
    );

    final data = response.data as Map<String, dynamic>;
    await _secureStorageService.saveUserRole(role.toJson());
    await _persistSession(data, fallbackRole: role.toJson());

    return UserModel.fromJson(data);
  }

  // TODO: Revert this after adding email check
  @override
  Future<bool> isEmailExist({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 1500));
    return false;
  }

  // @override
  // Future<bool> isEmailExist({required String email}) async {
  //   final response = await _dioClient.post(ApiConstants.emailAvailability, data: {'email': email});
  //   final data = response.data;
  //   return data == true || data?.toString().trim().toLowerCase() == 'true';
  // }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );

    final data = response.data as Map<String, dynamic>;
    await _persistSession(data, rememberMe: rememberMe);

    return UserModel.fromJson(data);
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final response = await _dioClient.get(ApiConstants.me);
    final data = response.data as Map<String, dynamic>;
    return UserModel.fromJson(data);
  }

  @override
  Future<void> deleteAccount() async {
    await _dioClient.delete(ApiConstants.me);
    await _secureStorageService.clearSession();
  }

  Future<void> _persistSession(
    Map<String, dynamic> data, {
    String? fallbackRole,
    bool rememberMe = false,
  }) async {
    final accessToken = data['accessToken'] as String?;
    if (accessToken != null && accessToken.isNotEmpty) {
      await _secureStorageService.saveToken(accessToken);
    }

    final userJson = data['user'] is Map<String, dynamic>
        ? data['user'] as Map<String, dynamic>
        : data;
    final userRole = userJson['role'] as String? ?? fallbackRole;
    if (userRole != null && userRole.isNotEmpty) {
      await _secureStorageService.saveUserRole(userRole);
    }

    final expiresIn = data['expiresIn'];
    if (rememberMe && expiresIn is int) {
      final expiresAt = DateTime.now()
          .add(Duration(seconds: expiresIn))
          .toIso8601String();
      await _secureStorageService.saveTokenExpiration(expiresAt);
    }
  }
}
