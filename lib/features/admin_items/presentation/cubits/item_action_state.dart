import 'package:first_clean/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_action_state.freezed.dart';

@freezed
sealed class ItemActionState with _$ItemActionState {
  const ItemActionState._();

  const factory ItemActionState.idle() = ItemActionIdle;
  const factory ItemActionState.running() = ItemActionRunning;
  const factory ItemActionState.done() = ItemActionDone;
  const factory ItemActionState.failed(Failure failure) = ItemActionFailed;

  bool get isBusy => this is ItemActionRunning || this is ItemActionDone;
}
