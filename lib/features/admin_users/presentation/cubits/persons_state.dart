import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'persons_state.freezed.dart';

@freezed
sealed class PersonsState with _$PersonsState {
  const factory PersonsState.loading() = PersonsLoading;
  const factory PersonsState.loaded(List<Person> persons) = PersonsLoaded;
  const factory PersonsState.failed(Failure failure) = PersonsFailed;
}
