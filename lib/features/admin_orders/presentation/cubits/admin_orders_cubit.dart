import 'package:first_clean/features/admin_orders/domain/usecases/get_admin_orders.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/admin_orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AdminOrdersCubit extends Cubit<AdminOrdersState> {
  AdminOrdersCubit(this._getOrders) : super(const AdminOrdersState.loading());

  final GetAdminOrders _getOrders;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    if (state is! AdminOrdersLoaded) emit(const AdminOrdersState.loading());
    final result = await _getOrders();
    if (isClosed || request != _request) return;
    emit(result.match(AdminOrdersState.failed, AdminOrdersState.loaded));
  }

  void reset() {
    _request++;
    emit(const AdminOrdersState.loading());
  }
}
