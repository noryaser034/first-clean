import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/domain/entities/order_status.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

abstract class OrderStatusesCubit extends Cubit<OrderStatusesState> {
  OrderStatusesCubit(this._fetch) : super(const OrderStatusesState.idle());

  final Future<Either<Failure, List<OrderStatus>>> Function() _fetch;
  int _request = 0;

  Future<void> load() async {
    if (state is OrderStatusesLoaded || state is OrderStatusesLoading) return;
    final request = ++_request;
    emit(const OrderStatusesState.loading());
    final result = await _fetch();
    if (isClosed || request != _request) return;
    emit(result.match(OrderStatusesState.failed, OrderStatusesState.loaded));
  }

  void reset() {
    _request++;
    emit(const OrderStatusesState.idle());
  }
}
