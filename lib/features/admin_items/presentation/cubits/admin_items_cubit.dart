import 'package:first_clean/features/admin_items/presentation/cubits/admin_items_state.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/usecases/get_all_items.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AdminItemsCubit extends Cubit<AdminItemsState> {
  AdminItemsCubit(this._getItems) : super(const AdminItemsState.loading());

  final GetAllItems _getItems;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    if (state is! AdminItemsLoaded) emit(const AdminItemsState.loading());
    final result = await _getItems();
    if (isClosed || request != _request) return;
    emit(result.match(AdminItemsState.failed, _loaded));
  }

  void toggle(int itemId) {
    if (state case final AdminItemsLoaded loaded) {
      final isExpanded = loaded.expandedId == itemId;
      emit(loaded.copyWith(expandedId: isExpanded ? null : itemId));
    }
  }

  AdminItemsState _loaded(List<Item> items) => AdminItemsState.loaded(
    items,
    expandedId: switch (state) {
      AdminItemsLoaded(:final expandedId) => expandedId,
      _ => items.firstOrNull?.itemID,
    },
  );
}
