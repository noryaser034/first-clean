import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_tag_state.freezed.dart';

@freezed
sealed class ItemTagState with _$ItemTagState {
  const ItemTagState._();

  bool get isBusy => switch (this) {
    ItemTagReady(:final isAdding, :final isAssigning) =>
      isAdding || isAssigning,
    _ => false,
  };

  const factory ItemTagState.loading() = ItemTagLoading;
  const factory ItemTagState.failed(Failure failure) = ItemTagFailed;
  const factory ItemTagState.ready({
    required List<OrderTag> tags,
    int? selectedId,
    @Default(false) bool isAdding,
    @Default(false) bool isAssigning,
    Failure? failure,
  }) = ItemTagReady;
  const factory ItemTagState.assigned() = ItemTagAssigned;
}
