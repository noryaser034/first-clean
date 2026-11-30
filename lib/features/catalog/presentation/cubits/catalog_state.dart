import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_state.freezed.dart';

@freezed
sealed class CatalogState with _$CatalogState {
  const CatalogState._();

  const factory CatalogState.loading() = CatalogLoading;
  const factory CatalogState.loaded(List<Item> items) = CatalogLoaded;
  const factory CatalogState.failed(Failure failure) = CatalogFailed;

  Item? itemById(int? itemId) => switch (this) {
    CatalogLoaded(:final items) =>
      items.where((item) => item.itemID == itemId).firstOrNull,
    _ => null,
  };
}
