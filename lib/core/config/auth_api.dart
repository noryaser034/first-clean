abstract final class AuthApi {
  static const loginPath = '/api/Auth/Login';
  static const registerPath = '/api/Auth/registered';
  static const refreshPath = '/api/Auth/RefreshAccessToken';

  static const accessToken = 'accessToken';
  static const refreshToken = 'refreshToken';
  static const role = 'role';

  static const _loginPhone = 'email';
  static const _loginPassword = 'passwordHash';
  static const _refreshPhone = 'email';
  static const _firstName = 'firstName';
  static const _lastName = 'lastName';
  static const _registerPhone = 'phoneNumber';
  static const _registerPassword = 'password';

  static Map<String, String> login({
    required String phone,
    required String password,
  }) => {_loginPhone: _phoneValue(phone), _loginPassword: password};

  static Map<String, String> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
  }) => {
    _firstName: firstName,
    _lastName: lastName,
    _registerPhone: _phoneValue(phone),
    _registerPassword: password,
  };

  static Map<String, String> refresh({
    required String phone,
    required String token,
  }) => {_refreshPhone: _phoneValue(phone), refreshToken: token};

  static String _phoneValue(String localPhone) => localPhone;
}
