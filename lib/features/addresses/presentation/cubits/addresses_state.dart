import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'addresses_state.freezed.dart';

@freezed
sealed class AddressesState with _$AddressesState {
  const AddressesState._();

  const factory AddressesState.loading() = AddressesLoading;
  const factory AddressesState.loaded(
    List<Address> addresses, {
    int? selectedId,
  }) = AddressesLoaded;
  const factory AddressesState.failed(Failure failure) = AddressesFailed;

  int? get selectedAddressId => switch (this) {
    AddressesLoaded(:final selectedId) => selectedId,
    _ => null,
  };
}
