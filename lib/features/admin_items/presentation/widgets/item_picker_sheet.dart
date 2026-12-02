import 'package:first_clean/core/config/item_catalog.dart';
import 'package:first_clean/core/theme/app_colors.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/theme/app_text_styles.dart';
import 'package:first_clean/core/utils/arabic_text.dart';
import 'package:first_clean/core/widgets/app_search_field.dart';
import 'package:first_clean/core/widgets/sheet_handle.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_dimens.dart';
import 'package:first_clean/features/admin_items/presentation/admin_item_strings.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_cubit.dart';
import 'package:first_clean/features/admin_items/presentation/cubits/item_action_state.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_bar.dart';
import 'package:first_clean/features/admin_items/presentation/widgets/item_picker_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemPickerSheet extends StatefulWidget {
  const ItemPickerSheet({required this.existing, super.key});

  final Set<String> existing;

  @override
  State<ItemPickerSheet> createState() => _ItemPickerSheetState();
}

class _ItemPickerSheetState extends State<ItemPickerSheet> {
  String? _selected;
  var _query = '';

  List<String> get _names {
    final query = ArabicText.normalize(_query.trim());
    if (query.isEmpty) return ItemCatalog.names;
    return ItemCatalog.names
        .where((name) => ArabicText.normalize(name).contains(query))
        .toList();
  }

  void _submit() {
    final name = _selected;
    if (name != null) context.read<ItemActionCubit>().createItem(name);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ItemActionCubit, ItemActionState>(
      listenWhen: (_, state) => state is ItemActionDone,
      listener: (context, _) => Navigator.of(context).pop(_selected),
      child: FractionallySizedBox(
        heightFactor: AdminItemDimens.pickerHeightFactor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            Expanded(child: _body),
            ItemPickerBar(selected: _selected, onSubmit: _submit),
          ],
        ),
      ),
    );
  }

  Widget get _body => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AdminItemDimens.pickerTop),
        Text(AdminItemStrings.pickTitle, style: AppTextStyles.h2),
        const SizedBox(height: AppDimens.s4),
        Text(
          AdminItemStrings.pickSubtitle,
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted),
        ),
        const SizedBox(height: AppDimens.s16),
        AppSearchField(
          hint: AdminItemStrings.searchHint,
          fillColor: AppColors.background,
          onChanged: (value) => setState(() => _query = value),
        ),
        Expanded(
          child: ItemPickerGrid(
            names: _names,
            existing: widget.existing,
            selected: _selected,
            onSelect: (name) => setState(() => _selected = name),
          ),
        ),
      ],
    ),
  );
}
