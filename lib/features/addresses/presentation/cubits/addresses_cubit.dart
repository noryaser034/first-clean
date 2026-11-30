import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/domain/usecases/get_my_addresses.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddressesCubit extends Cubit<AddressesState> {
  AddressesCubit(this._getMyAddresses) : super(const AddressesState.loading());

  final GetMyAddresses _getMyAddresses;
  int _request = 0;

  Future<void> load() {
    final selectedId = state.selectedAddressId;
    return _fetch((ids) => ids.contains(selectedId) ? selectedId : ids.first);
  }

  Future<void> loadIfNeeded() async {
    if (state is! AddressesLoaded) await load();
  }

  Future<void> loadNewest() =>
      _fetch((ids) => ids.reduce((a, b) => a > b ? a : b));

  void select(int addressId) {
    if (state case final AddressesLoaded loaded) {
      emit(loaded.copyWith(selectedId: addressId));
    }
  }

  void reset() {
    _request++;
    emit(const AddressesState.loading());
  }

  Future<void> _fetch(int? Function(List<int> ids) choose) async {
    final request = ++_request;
    emit(const AddressesState.loading());
    final result = await _getMyAddresses();
    if (isClosed || request != _request) return;
    emit(
      result.match(
        AddressesState.failed,
        (addresses) => _loaded(addresses, choose),
      ),
    );
  }

  AddressesState _loaded(
    List<Address> addresses,
    int? Function(List<int> ids) choose,
  ) {
    final ids = [for (final address in addresses) address.addressID];
    return AddressesState.loaded(
      addresses,
      selectedId: ids.isEmpty ? null : choose(ids),
    );
  }
}
