import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:first_clean/features/addresses/domain/usecases/create_address.dart';
import 'package:first_clean/features/addresses/presentation/cubits/new_address_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class NewAddressCubit extends Cubit<NewAddressState> {
  NewAddressCubit(this._createAddress) : super(const NewAddressState.idle());

  final CreateAddress _createAddress;

  Future<void> save(NewAddress address) async {
    if (state.isBusy) return;
    emit(const NewAddressState.saving());
    final result = await _createAddress(address);
    if (isClosed) return;
    emit(
      result.match(
        NewAddressState.failed,
        (_) => const NewAddressState.saved(),
      ),
    );
  }
}
