import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'person_state.freezed.dart';

@freezed
sealed class PersonState with _$PersonState {
  const factory PersonState.loading() = PersonLoading;
  const factory PersonState.loaded(Person person) = PersonLoaded;
  const factory PersonState.failed(Failure failure) = PersonFailed;
}
