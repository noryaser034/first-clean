import 'package:first_clean/features/admin_orders/domain/usecases/get_offline_order_items.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_items_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OfflineItemsCubit extends Cubit<OfflineItemsState> {
  OfflineItemsCubit(this._getItems) : super(const OfflineItemsState.loading());

  final GetOfflineOrderItems _getItems;

  Future<void> load() async {
    if (state is! OfflineItemsLoaded) emit(const OfflineItemsState.loading());
    final result = await _getItems();
    if (isClosed) return;
    emit(result.match(OfflineItemsState.failed, OfflineItemsState.loaded));
  }
}
