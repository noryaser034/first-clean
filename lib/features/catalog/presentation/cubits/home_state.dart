import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default('') String query,
    @Default(false) bool showsAll,
    int? openedItemId,
  }) = _HomeState;

  static const previewCount = 6;

  List<Item> visible(List<Item> items) {
    final term = ArabicText.normalize(query);
    if (term.isNotEmpty) {
      return items
          .where((item) => ArabicText.normalize(item.itemName).contains(term))
          .toList();
    }
    return showsAll ? items : items.take(previewCount).toList();
  }
}
