import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';
import 'package:first_clean/core/network/bare_dio.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/core/session/auth_tokens.dart';
import 'package:first_clean/core/session/credential_store.dart';
import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/session/stored_session.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionRefresher {
  SessionRefresher(
    @bareDio this._dio,
    this._storage,
    this._expiry,
    this._credentials,
  );

  static const _rejections = {400, 401, 403};

  final Dio _dio;
  final SessionStorage _storage;
  final SessionExpiry _expiry;
  final CredentialStore _credentials;
  Future<String?>? _ongoing;

  Future<String?> refresh(String rejectedToken) =>
      _ongoing ??= _refresh(rejectedToken).whenComplete(() => _ongoing = null);

  Future<String?> _refresh(String rejectedToken) async {
    final stored = await _storage.read();
    if (stored == null) return null;
    if (stored.accessToken != rejectedToken) return stored.accessToken;
    final tokens = await _requestTokens(stored) ?? await _reLogin();
    if (await _storage.read() != stored) return null;
    return tokens == null ? _expire(stored.login) : _save(stored, tokens);
  }

  Future<AuthTokens?> _requestTokens(StoredSession stored) async {
    final token = stored.refreshToken;
    if (token == null) return null;
    try {
      final response = await _dio.post<Object?>(
        AuthApi.refreshPath,
        data: AuthApi.refresh(
          login: stored.login,
          email: stored.email,
          token: token,
        ),
      );
      return AuthTokens.fromBody(Envelope.accepted(response.data));
    } on DioException catch (error) {
      if (_isRejected(error)) return null;
      rethrow;
    } on Object {
      return null;
    }
  }

  Future<AuthTokens?> _reLogin() async {
    final credentials = await _credentials.read();
    if (credentials == null) return null;
    try {
      final response = await _dio.post<Object?>(
        AuthApi.loginPath,
        data: AuthApi.login(
          login: credentials.login,
          password: credentials.password,
        ),
      );
      return AuthTokens.fromBody(Envelope.accepted(response.data));
    } on DioException catch (error) {
      if (_isRejected(error)) await _credentials.clear();
      return null;
    } on Object {
      return null;
    }
  }

  bool _isRejected(DioException error) =>
      _rejections.contains(error.response?.statusCode);

  Future<String> _save(StoredSession stored, AuthTokens tokens) async {
    await _storage.write(
      stored.copyWith(
        accessToken: tokens.access,
        refreshToken: tokens.refresh ?? stored.refreshToken,
      ),
    );
    return tokens.access;
  }

  Future<String?> _expire(String phone) async {
    await _storage.clear();
    await _credentials.clear();
    _expiry.notifyExpired(phone: phone);
    return null;
  }
}
