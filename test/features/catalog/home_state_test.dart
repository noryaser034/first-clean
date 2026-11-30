import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/cubits/home_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final items = [
    for (final (index, name) in const [
      'قميص',
      'فستان',
      'بنطلون',
      'بدلة',
      'بطانية',
      'ستارة',
      'إسدال',
    ].indexed)
      Item(itemID: index, itemName: name, services: const []),
  ];

  List<String> search(String query) => [
    for (final item in HomeState(query: query).visible(items)) item.itemName,
  ];

  test('previews six items until all are requested', () {
    expect(const HomeState().visible(items), hasLength(6));
    expect(const HomeState(showsAll: true).visible(items), hasLength(7));
  });

  test('searches every item ignoring Arabic letter variants', () {
    expect(search(' بدله '), ['بدلة']);
    expect(search('اسدال'), ['إسدال']);
    expect(search('حذاء'), isEmpty);
  });
}
