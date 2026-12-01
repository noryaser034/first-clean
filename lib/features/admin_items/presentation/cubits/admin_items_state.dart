import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_items_state.freezed.dart';

@freezed
sealed class AdminItemsState with _$AdminItemsState {
  const factory AdminItemsState.loading() = AdminItemsLoading;
  const factory AdminItemsState.loaded(List<Item> items, {int? expandedId}) =
      AdminItemsLoaded;
  const factory AdminItemsState.failed(Failure failure) = AdminItemsFailed;
}
