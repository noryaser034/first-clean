import 'package:first_clean/features/admin_users/domain/usecases/get_person.dart';
import 'package:first_clean/features/admin_users/presentation/cubits/person_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PersonCubit extends Cubit<PersonState> {
  PersonCubit(this._getPerson, @factoryParam this._personId)
    : super(const PersonState.loading());

  final GetPerson _getPerson;
  final int _personId;

  Future<void> load() async {
    if (state is! PersonLoaded) emit(const PersonState.loading());
    final result = await _getPerson(_personId);
    if (isClosed) return;
    emit(result.match(PersonState.failed, PersonState.loaded));
  }
}
