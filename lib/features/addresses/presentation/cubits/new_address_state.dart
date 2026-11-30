import 'package:first_clean/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_address_state.freezed.dart';

@freezed
sealed class NewAddressState with _$NewAddressState {
  const NewAddressState._();

  const factory NewAddressState.idle() = NewAddressIdle;
  const factory NewAddressState.saving() = NewAddressSaving;
  const factory NewAddressState.saved() = NewAddressSaved;
  const factory NewAddressState.failed(Failure failure) = NewAddressFailed;

  bool get isBusy => this is NewAddressSaving || this is NewAddressSaved;
}
