import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/utils/login_id.dart';

abstract final class AuthApi {
  static const loginPath = '/api/Auth/Login';
  static const registerPath = '/api/Auth/registered';
  static const refreshPath = '/api/Auth/RefreshAccessToken';

  static const data = 'data';
  static const accessToken = 'accessToken';
  static const refreshToken = 'refreshToken';

  static const _email = 'email';
  static const _loginPassword = 'passwordHash';
  static const _firstName = 'firstName';
  static const _lastName = 'lastName';
  static const _phone = 'phoneNumber';
  static const _password = 'password';
  static const _role = 'role';
  static const _emailDomain = 'firstclean.invalid';

  static Map<String, String> login({
    required String login,
    required String password,
  }) => {_email: _emailOf(login), _loginPassword: password};

  static Map<String, String> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
  }) => {
    _firstName: firstName,
    _lastName: lastName,
    _phone: phone,
    _password: password,
    _email: _emailOf(phone),
    _role: UserRole.user.apiName,
  };

  static Map<String, String> refresh({
    required String login,
    required String token,
  }) => {_email: _emailOf(login), refreshToken: token};

  static String _emailOf(String login) =>
      LoginId.isEmail(login) ? login : '$login@$_emailDomain';
}
