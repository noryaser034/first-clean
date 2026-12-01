import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_orders/presentation/offline_order_strings.dart';
import 'package:first_clean/features/orders/domain/order_errors.dart';

abstract final class OfflineOrderMessages {
  static const _serverMessages = {
    OrderErrors.unavailableItems: OfflineOrderStrings.unavailableItems,
    OrderErrors.invalidItem: OfflineOrderStrings.invalidItem,
  };

  static String of(Failure failure) => switch (failure) {
    ApiFailure(:final serverMessage) =>
      _serverMessages[serverMessage] ?? serverMessage,
    TimeoutFailure() => OfflineOrderStrings.uncertainOrder,
    _ => failure.message,
  };
}
