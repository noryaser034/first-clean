import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_tile.dart';
import 'package:flutter/widgets.dart';

class ItemPickerGrid extends StatelessWidget {
  const ItemPickerGrid({
    required this.names,
    required this.existing,
    required this.selected,
    required this.onSelect,
    super.key,
  });

  final List<String> names;
  final Set<String> existing;
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.only(top: AdminItemDimens.pickerGridTop),
      itemCount: names.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: AdminItemDimens.pickerColumns,
        crossAxisSpacing: AdminItemDimens.pickerSpacing,
        mainAxisSpacing: AdminItemDimens.pickerSpacing,
        childAspectRatio: AdminItemDimens.pickerTileAspect,
      ),
      itemBuilder: (_, index) {
        final name = names[index];
        return ItemPickerTile(
          name: name,
          exists: existing.contains(name),
          isSelected: selected == name,
          onTap: () => onSelect(name),
        );
      },
    );
  }
}
