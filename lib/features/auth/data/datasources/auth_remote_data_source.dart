import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/core/session/auth_tokens.dart';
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
      AuthApi.login(phone: credentials.login, password: credentials.password),
    );
    return AuthTokens.fromBody(body);
  }

  Future<void> register(Registration registration) => _post(
    AuthApi.registerPath,
    AuthApi.register(
      firstName: registration.firstName,
      lastName: registration.lastName,
      phone: registration.phone,
      password: registration.password,
    ),
  );

  Future<Object?> _post(String path, Map<String, String> json) async {
    final response = await _dio.post<Object?>(path, data: json);
    return Envelope.accepted(response.data);
  }
}
