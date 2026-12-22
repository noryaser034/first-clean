import 'package:first_clean/features/admin_orders/domain/entities/order_tag.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/assign_tag.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/create_tag.dart';
import 'package:first_clean/features/admin_orders/domain/usecases/get_available_tags.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/item_tag_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ItemTagCubit extends Cubit<ItemTagState> {
  ItemTagCubit(
    this._getTags,
    this._createTag,
    this._assignTag,
    @factoryParam this._orderItemId,
  ) : super(const ItemTagState.loading());

  final GetAvailableTags _getTags;
  final CreateTag _createTag;
  final AssignTag _assignTag;
  final int _orderItemId;

  Future<void> load() async {
    emit(const ItemTagState.loading());
    final result = await _getTags();
    if (isClosed) return;
    emit(
      result.match(
        ItemTagState.failed,
        (tags) => ItemTagState.ready(tags: tags),
      ),
    );
  }

  void select(int tagId) {
    final current = _ready;
    if (current == null || current.isBusy) return;
    emit(current.copyWith(selectedId: tagId, failure: null));
  }

  Future<bool> create(String tagCode) async {
    final current = _ready;
    if (current == null || current.isBusy) return false;
    final code = tagCode.trim();
    emit(current.copyWith(isAdding: true, failure: null));
    final created = await _createTag(code);
    final tags = await created.match((_) async => null, (_) => _getTags());
    if (isClosed) return false;
    final failure = created.getLeft().toNullable();
    emit(
      tags == null
          ? current.copyWith(isAdding: false, failure: failure)
          : tags.match(
              (error) => current.copyWith(isAdding: false, failure: error),
              (all) => ItemTagState.ready(
                tags: all,
                selectedId: _idOf(all, code) ?? current.selectedId,
              ),
            ),
    );
    return created.isRight();
  }

  Future<void> assign() async {
    final current = _ready;
    final tagId = current?.selectedId;
    if (current == null || tagId == null || current.isBusy) return;
    emit(current.copyWith(isAssigning: true, failure: null));
    final result = await _assignTag(_orderItemId, tagId);
    if (isClosed) return;
    emit(
      result.match(
        (failure) => current.copyWith(isAssigning: false, failure: failure),
        (_) => const ItemTagState.assigned(),
      ),
    );
  }

  ItemTagReady? get _ready => switch (state) {
    final ItemTagReady ready => ready,
    _ => null,
  };

  int? _idOf(List<OrderTag> tags, String code) => tags
      .where((tag) => tag.tagCode.toLowerCase() == code.toLowerCase())
      .firstOrNull
      ?.tagID;
}
