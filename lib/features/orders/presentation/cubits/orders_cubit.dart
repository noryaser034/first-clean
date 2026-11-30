import 'package:first_clean/features/orders/domain/usecases/get_my_orders.dart';
import 'package:first_clean/features/orders/presentation/cubits/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._getMyOrders) : super(const OrdersState.loading());

  final GetMyOrders _getMyOrders;
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    if (state is! OrdersLoaded) emit(const OrdersState.loading());
    final result = await _getMyOrders();
    if (isClosed || request != _request) return;
    emit(result.match(OrdersState.failed, OrdersState.loaded));
  }

  void reset() {
    _request++;
    emit(const OrdersState.loading());
  }
}
