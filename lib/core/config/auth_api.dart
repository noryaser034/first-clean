import 'package:first_clean/core/session/user_role.dart';

abstract final class AuthApi {
  static const loginPath = '/api/Auth/Login';
  static const registerPath = '/api/Auth/registered';
  static const refreshPath = '/api/Auth/RefreshAccessToken';

  static const data = 'data';
  static const accessToken = 'accessToken';
  static const refreshToken = 'refreshToken';
  static const lastName = 'lastName';

  static const email = 'email';
  static const _loginPassword = 'password';
  static const _firstName = 'firstName';
  static const _phone = 'phoneNumber';
  static const _password = 'password';
  static const _role = 'role';
  static const _emailDomain = 'firstclean.invalid';

  static Map<String, String> login({
    required String login,
    required String password,
  }) => {_phone: login, _loginPassword: password};

  static Map<String, String> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
  }) => {
    _firstName: firstName,
    AuthApi.lastName: lastName,
    _phone: phone,
    _password: password,
    email: _emailOf(phone),
    _role: UserRole.user.apiName,
  };

  static Map<String, String> refresh({
    required String login,
    required String token,
    String? email,
  }) => {
    AuthApi.email: email != null && email.isNotEmpty ? email : _emailOf(login),
    refreshToken: token,
  };

  static String? phoneOf(String email) {
    const suffix = '@$_emailDomain';
    return email.toLowerCase().endsWith(suffix)
        ? email.substring(0, email.length - suffix.length)
        : null;
  }

  static String _emailOf(String phone) => '$phone@$_emailDomain';
}
