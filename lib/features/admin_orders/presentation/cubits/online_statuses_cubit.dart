import 'package:first_clean/features/admin_orders/domain/usecases/get_online_statuses.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_cubit.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnlineStatusesCubit extends OrderStatusesCubit {
  OnlineStatusesCubit(GetOnlineStatuses getStatuses) : super(getStatuses.call);
}
