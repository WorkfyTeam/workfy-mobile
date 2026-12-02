import 'package:workbridge/core/constants/api_constants.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String role,
  });

  Future<UserModel> login({
    required String email,
    required String password,
    bool rememberMe = false,
  });

  Future<UserModel> getCurrentUser();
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
    required String role,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.register,
      data: {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'role': role,
      },
    );

    final data = response.data as Map<String, dynamic>;
    await _secureStorageService.saveUserRole(role);
    await _persistSession(data, fallbackRole: role);

    final model = UserModel.fromJson(data);
    return model.lastName.isEmpty ? model.copyWith(lastName: lastName) : model;
  }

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
    final response = await _dioClient.get(
      ApiConstants.currentUserEssentialData,
    );
    final data = response.data as Map<String, dynamic>;
    return UserModel.fromJson(data);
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

    final refreshToken = data['refreshToken'] as String?;
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await _secureStorageService.saveRefreshToken(refreshToken);
    }

    final userRole = data['role'] as String? ?? fallbackRole;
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
