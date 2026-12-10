import 'package:first_clean/core/config/auth_api.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('refresh sends only the refresh token', () {
    expect(AuthApi.refresh('r'), {'refreshToken': 'r'});
  });

  test('login sends the phone number and the password', () {
    expect(AuthApi.login(phone: '01012345678', password: 'secret12'), {
      'phoneNumber': '01012345678',
      'password': 'secret12',
    });
  });

  test('auth calls use the numbered paths', () {
    expect(AuthApi.registerPath, '/api/Auth/01_registered');
    expect(AuthApi.loginPath, '/api/Auth/02_Login');
    expect(AuthApi.refreshPath, '/api/Auth/04_RefreshAccessToken');
  });
}
