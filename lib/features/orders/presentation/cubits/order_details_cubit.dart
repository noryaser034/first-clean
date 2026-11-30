import 'package:first_clean/features/orders/domain/usecases/get_order_details.dart';
import 'package:first_clean/features/orders/presentation/cubits/order_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this._getDetails, @factoryParam this._orderId)
    : super(const OrderDetailsState.loading());

  final GetOrderDetails _getDetails;
  final int _orderId;

  Future<void> load() async {
    if (state is! OrderDetailsLoaded) emit(const OrderDetailsState.loading());
    final result = await _getDetails(_orderId);
    if (isClosed) return;
    emit(result.match(OrderDetailsState.failed, OrderDetailsState.loaded));
  }
}
