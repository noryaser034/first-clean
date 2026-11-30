import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'registration.freezed.dart';

@Freezed(toStringOverride: false)
abstract class Registration with _$Registration {
  const Registration._();

  const factory Registration({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
  }) = _Registration;

  Credentials get credentials => Credentials(email: email, password: password);
}
