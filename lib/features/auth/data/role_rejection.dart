import 'package:dio/dio.dart';
import 'package:first_clean/core/config/auth_api.dart';

abstract final class RoleRejection {
  static bool matches(DioException error) {
    if (error.response?.statusCode != 400) return false;
    return switch (error.response?.data) {
      {'errors': final Map<dynamic, dynamic> errors} => errors.keys.any(
        _isRole,
      ),
      _ => false,
    };
  }

  static bool _isRole(Object? field) =>
      field.toString().toLowerCase() == AuthApi.role;
}
