import 'package:first_clean/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_status.freezed.dart';

@freezed
sealed class OfflineStatus with _$OfflineStatus {
  const factory OfflineStatus.editing() = OfflineEditing;
  const factory OfflineStatus.submitting() = OfflineSubmitting;
  const factory OfflineStatus.created(int orderId) = OfflineCreated;
  const factory OfflineStatus.failed(Failure failure) = OfflineFailed;
}
