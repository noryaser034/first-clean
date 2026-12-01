import 'package:first_clean/core/widgets/app_select_box.dart';
import 'package:flutter/material.dart';

class AppSelect<T> extends StatelessWidget {
  const AppSelect({
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onSelected,
    super.key,
  });

  final T value;
  final List<T> options;
  final String Function(T option) labelOf;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      onSelected: onSelected,
      tooltip: labelOf(value),
      position: PopupMenuPosition.under,
      itemBuilder: (_) => [
        for (final option in options)
          PopupMenuItem(value: option, child: Text(labelOf(option))),
      ],
      child: AppSelectBox(label: labelOf(value)),
    );
  }
}
