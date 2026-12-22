import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_items_state.freezed.dart';

@freezed
sealed class OfflineItemsState with _$OfflineItemsState {
  const factory OfflineItemsState.loading() = OfflineItemsLoading;
  const factory OfflineItemsState.loaded(List<Item> items) = OfflineItemsLoaded;
  const factory OfflineItemsState.failed(Failure failure) = OfflineItemsFailed;
}
