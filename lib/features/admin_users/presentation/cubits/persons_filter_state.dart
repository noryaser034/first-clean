import 'package:first_clean/core/session/user_role.dart';
import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_group.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'persons_filter_state.freezed.dart';

@freezed
abstract class PersonsFilterState with _$PersonsFilterState {
  const PersonsFilterState._();

  const factory PersonsFilterState({
    @Default(PersonGroup.all) PersonGroup group,
    @Default('') String query,
  }) = _PersonsFilterState;

  List<Person> apply(List<Person> persons) => persons.where(_matches).toList();

  bool _matches(Person person) =>
      _matchesGroup(person.userRole) && _matchesQuery(person);

  bool _matchesGroup(UserRole? role) => switch (group) {
    PersonGroup.all => true,
    PersonGroup.customers => role == UserRole.user,
    PersonGroup.admins => role != null && role.isAdmin,
  };

  bool _matchesQuery(Person person) {
    final term = ArabicText.westernDigits(ArabicText.normalize(query));
    return ArabicText.normalize(person.fullName).contains(term) ||
        person.phone.contains(term);
  }
}
