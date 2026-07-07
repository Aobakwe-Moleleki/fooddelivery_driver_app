import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/error/dio_exception_mapper.dart';
import '../models/auth_requests.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

/// Thin wrapper over Dio. Returns parsed models or throws one of our
/// typed exceptions (via DioExceptionMapper) -- never throws a raw
/// DioException past this layer. The repository is the only caller.
@injectable
class AuthApiService {
  final Dio _dio;

  AuthApiService(this._dio);

  Future<AuthResponseModel> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.login,
        data: request.toJson(),
      );
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    }
  }

  Future<AuthResponseModel> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: request.toJson(),
      );
      return AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    }
  }

  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _dio.get(ApiEndpoints.me);
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post(ApiEndpoints.logout);
    } on DioException catch (e) {
      // Logout is best-effort server-side; we clear local state regardless.
      throw DioExceptionMapper.map(e);
    }
  }
}
