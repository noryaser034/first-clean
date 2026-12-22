import 'package:first_clean/features/admin_orders/domain/usecases/get_offline_statuses.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_statuses_cubit.dart';
import 'package:injectable/injectable.dart';

@injectable
class OfflineStatusesCubit extends OrderStatusesCubit {
  OfflineStatusesCubit(GetOfflineStatuses getStatuses)
    : super(getStatuses.call);
}
