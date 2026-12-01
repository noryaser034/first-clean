import 'package:first_clean/features/admin_users/presentation/cubits/person_group.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_filter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PersonsFilterCubit extends Cubit<PersonsFilterState> {
  PersonsFilterCubit() : super(const PersonsFilterState());

  void selectGroup(PersonGroup group) => emit(state.copyWith(group: group));

  void search(String query) => emit(state.copyWith(query: query));
}
