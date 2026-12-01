import 'package:first_clean/core/utils/role_mapper.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_group.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_state.dart';
import 'package:flutter_test/flutter_test.dart';

Person _person(
  int id,
  String first,
  String role, {
  String phone = '01012345678',
  String email = '',
}) => Person(
  personID: id,
  firstName: first,
  lastName: '',
  email: email,
  role: role,
  phoneNumber: phone,
);

void main() {
  test('hides the internal email and shows the phone', () {
    final person = _person(
      1,
      '',
      'User',
      phone: '',
      email: '01099887766@FirstClean.invalid',
    );
    expect(person.publicEmail, isEmpty);
    expect(person.phone, '01099887766');
    expect(person.displayName, '01099887766');
    final public = _person(2, 'سارة', 'User', email: 'sara@example.com');
    expect(public.publicEmail, 'sara@example.com');
    expect(public.phone, '01012345678');
  });

  test('filters by role, name and phone', () {
    final persons = [
      _person(1, 'أحمد', 'User'),
      _person(2, 'منى', 'Admin', phone: '01155554444'),
      _person(3, 'فؤاد', 'SuperAdmin', phone: '01000001111'),
      _person(4, 'كريم', 'Other', phone: '01233332222'),
    ];
    List<int> ids(PersonsFilterState filter) => [
      for (final person in filter.apply(persons)) person.personID,
    ];
    expect(ids(const PersonsFilterState()), [1, 2, 3, 4]);
    expect(ids(const PersonsFilterState(group: PersonGroup.customers)), [1]);
    expect(ids(const PersonsFilterState(group: PersonGroup.admins)), [2, 3]);
    expect(ids(const PersonsFilterState(query: 'احمد')), [1]);
    expect(ids(const PersonsFilterState(query: '٠١١٥')), [2]);
  });

  test('names unknown roles as sent', () {
    expect(RoleMapper.styleOf('Driver').label, 'Driver');
    expect(RoleMapper.styleOf('Admin').label, 'أدمن');
  });
}
