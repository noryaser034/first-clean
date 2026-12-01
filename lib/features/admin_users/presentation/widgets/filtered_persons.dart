import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_cubit.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/person_card.dart';
import 'package:first_clean/features/admin_users/presentation/widgets/persons_empty.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilteredPersons extends StatelessWidget {
  const FilteredPersons({required this.persons, super.key});

  final List<Person> persons;

  @override
  Widget build(BuildContext context) {
    final visible = context.watch<PersonsFilterCubit>().state.apply(persons);
    if (visible.isEmpty) {
      return SliverToBoxAdapter(
        child: PersonsEmpty(hasPersons: persons.isNotEmpty),
      );
    }
    return SliverList.separated(
      itemCount: visible.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppDimens.s10),
      itemBuilder: (_, index) => PersonCard(person: visible[index]),
    );
  }
}
