import 'package:freezed_annotation/freezed_annotation.dart';

part 'credentials.freezed.dart';

@Freezed(toStringOverride: false)
abstract class Credentials with _$Credentials {
  const factory Credentials({required String email, required String password}) =
      _Credentials;
}
