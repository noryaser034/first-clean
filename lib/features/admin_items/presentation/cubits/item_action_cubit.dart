import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:first_clean/features/admin_items/domain/usecases/create_item.dart';
import 'package:first_clean/features/admin_items/domain/usecases/create_service.dart';
import 'package:first_clean/features/admin_items/domain/usecases/delete_item.dart';
import 'package:first_clean/features/admin_items/domain/usecases/update_service.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class ItemActionCubit extends Cubit<ItemActionState> {
  ItemActionCubit(
    this._createItem,
    this._createService,
    this._updateService,
    this._deleteItem,
  ) : super(const ItemActionState.idle());

  final CreateItem _createItem;
  final CreateService _createService;
  final UpdateService _updateService;
  final DeleteItem _deleteItem;

  Future<void> createItem(String name) => _run(() => _createItem(name));

  Future<void> createService(NewService service) =>
      _run(() => _createService(service));

  Future<void> updateService(ServiceChange change) =>
      _run(() => _updateService(change));

  Future<void> deleteItem(int itemId) => _run(() => _deleteItem(itemId));

  Future<void> _run(Future<Either<Failure, Unit>> Function() action) async {
    if (state.isBusy) return;
    emit(const ItemActionState.running());
    final result = await action();
    if (isClosed) return;
    emit(
      result.match(ItemActionState.failed, (_) => const ItemActionState.done()),
    );
  }
}
