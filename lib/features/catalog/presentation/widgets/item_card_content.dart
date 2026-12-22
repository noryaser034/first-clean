import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/money_formatter.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/presentation/catalog_strings.dart';
import 'package:first_clean/features/catalog/presentation/widgets/item_circle.dart';
import 'package:flutter/widgets.dart';

class ItemCardContent extends StatelessWidget {
  const ItemCardContent({required this.item, super.key});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppDimens.s4,
        AppDimens.s12,
        AppDimens.s4,
        0,
      ),
      child: Column(
        children: [
          ItemCircle(itemName: item.itemName),
          const SizedBox(height: AppDimens.s6),
          _line(item.itemName, AppTextStyles.bodyStrong),
          _line(_price, AppTextStyles.caption),
        ],
      ),
    );
  }

  String get _price => switch (item.fixedMinPrice) {
    final price? => CatalogStrings.from(MoneyFormatter.format(price)),
    null when item.isDynamicOnly => CatalogStrings.dynamicPriceShort,
    null => CatalogStrings.unavailable,
  };

  Text _line(String text, TextStyle style) =>
      Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style);
}
