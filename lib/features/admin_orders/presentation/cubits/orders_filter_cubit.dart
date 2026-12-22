import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class OrdersFilterCubit extends Cubit<OrdersFilterState> {
  OrdersFilterCubit() : super(const OrdersFilterState());

  void selectSource(OrderSource source) =>
      emit(state.copyWith(source: source, statusId: null));

  void selectStatus(int? statusId) => emit(state.copyWith(statusId: statusId));

  void search(String query) => emit(state.copyWith(query: query));

  void toggleSearch() =>
      emit(state.copyWith(isSearching: !state.isSearching, query: ''));
}
