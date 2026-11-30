import 'package:first_clean/core/config/app_strings.dart';
import 'package:first_clean/core/theme/app_dimens.dart';
import 'package:first_clean/core/widgets/app_chip.dart';
import 'package:first_clean/core/widgets/quantity_stepper.dart';
import 'package:first_clean/core/widgets/segmented_control.dart';
import 'package:first_clean/core/widgets/status_select.dart';
import 'package:first_clean/features/kit/presentation/kit_statuses.dart';
import 'package:first_clean/features/kit/presentation/kit_strings.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_section.dart';
import 'package:first_clean/features/kit/presentation/widgets/kit_value.dart';
import 'package:flutter/material.dart';

class KitSelectors extends StatelessWidget {
  const KitSelectors({super.key});

  static const _segments = [
    KitStrings.all,
    AppStrings.online,
    AppStrings.offline,
  ];
  static const _chips = [KitStrings.allStatuses, KitStrings.pending];

  @override
  Widget build(BuildContext context) {
    return KitSection(
      title: KitStrings.selectors,
      children: [
        _statusSelect('InProgress', isLarge: true),
        for (final option in KitStatuses.options) _statusSelect(option.name),
        KitValue<int>(
          initial: 0,
          builder: (value, onChanged) => SegmentedControl(
            labels: _segments,
            selectedIndex: value,
            onSelected: onChanged,
          ),
        ),
        KitValue<int>(initial: 0, builder: _chipRow),
        KitValue<int>(
          initial: 2,
          builder: (value, onChanged) => Align(
            alignment: AlignmentDirectional.centerEnd,
            child: QuantityStepper(quantity: value, onChanged: onChanged),
          ),
        ),
      ],
    );
  }

  Widget _statusSelect(String name, {bool isLarge = false}) => KitValue<String>(
    initial: name,
    builder: (value, onChanged) => StatusSelect(
      statusName: value,
      options: KitStatuses.options,
      isLarge: isLarge,
      onSelected: (option) => onChanged(option.name),
    ),
  );

  Widget _chipRow(int value, ValueChanged<int> onChanged) => Wrap(
    spacing: AppDimens.s8,
    children: [
      for (final (index, label) in _chips.indexed)
        AppChip(
          label: label,
          isSelected: index == value,
          onTap: () => onChanged(index),
        ),
    ],
  );
}
