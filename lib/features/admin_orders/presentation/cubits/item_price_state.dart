import 'package:first_clean/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_price_state.freezed.dart';

@freezed
sealed class ItemPriceState with _$ItemPriceState {
  const ItemPriceState._();

  const factory ItemPriceState.idle() = ItemPriceIdle;
  const factory ItemPriceState.saving() = ItemPriceSaving;
  const factory ItemPriceState.saved() = ItemPriceSaved;
  const factory ItemPriceState.failed(Failure failure) = ItemPriceFailed;

  bool get isBusy => this is ItemPriceSaving || this is ItemPriceSaved;
}
