import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/error/api_exception.dart';
import 'package:first_clean/features/auth/data/models/login_request.dart';
import 'package:first_clean/features/auth/data/models/register_request.dart';
import 'package:first_clean/features/auth/data/models/token_response.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._dio);

  final Dio _dio;

  Future<TokenResponse> login(LoginRequest request) async {
    final body = await _post(Endpoints.login, request.toJson());
    return TokenResponse.fromBody(body);
  }

  Future<void> register(RegisterRequest request) =>
      _post(Endpoints.register, request.toJson());

  Future<Object?> _post(String path, Map<String, dynamic> json) async {
    final response = await _dio.post<Object?>(path, data: json);
    final body = response.data;
    if (body case {'isSuccess': false}) {
      throw ApiException(message: body['message']?.toString() ?? '');
    }
    return body;
  }
}
