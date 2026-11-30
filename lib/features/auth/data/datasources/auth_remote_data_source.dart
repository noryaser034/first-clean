import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/core/session/auth_tokens.dart';
import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/features/auth/data/role_rejection.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._dio);

  final Dio _dio;

  Future<AuthTokens> login(Credentials credentials) async {
    final body = await _post(
      AuthApi.loginPath,
      AuthApi.login(phone: credentials.phone, password: credentials.password),
    );
    return AuthTokens.fromBody(body);
  }

  Future<void> register(Registration registration) async {
    final json = AuthApi.register(
      firstName: registration.firstName,
      lastName: registration.lastName,
      phone: registration.phone,
      password: registration.password,
    );
    try {
      await _post(AuthApi.registerPath, json);
    } on DioException catch (error) {
      if (!RoleRejection.matches(error)) rethrow;
      json[AuthApi.role] = UserRole.user.apiName;
      await _post(AuthApi.registerPath, json);
    }
  }

  Future<Object?> _post(String path, Map<String, String> json) async {
    final response = await _dio.post<Object?>(path, data: json);
    return Envelope.accepted(response.data);
  }
}
