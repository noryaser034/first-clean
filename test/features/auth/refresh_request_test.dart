import 'package:first_clean/core/config/auth_api.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('refresh sends the real email when it is not empty', () {
    expect(
      AuthApi.refresh(
        login: '01012345678',
        token: 'r',
        email: 'owner@firstclean.com',
      ),
      {'email': 'owner@firstclean.com', 'refreshToken': 'r'},
    );
  });

  test('refresh builds the internal email when none or empty', () {
    const built = {
      'email': '01012345678@firstclean.invalid',
      'refreshToken': 'r',
    };
    expect(AuthApi.refresh(login: '01012345678', token: 'r'), built);
    expect(AuthApi.refresh(login: '01012345678', token: 'r', email: ''), built);
  });
}
