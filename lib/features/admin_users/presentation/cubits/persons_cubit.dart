import 'package:first_clean/features/admin_users/domain/usecases/get_persons.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/persons_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PersonsCubit extends Cubit<PersonsState> {
  PersonsCubit(this._getPersons) : super(const PersonsState.loading());

  final GetPersons _getPersons;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    if (state is! PersonsLoaded) emit(const PersonsState.loading());
    final result = await _getPersons();
    if (isClosed || request != _request) return;
    emit(result.match(PersonsState.failed, PersonsState.loaded));
  }
}
